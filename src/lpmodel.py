"""Small solver-independent MILP container.

The model is built in plain Python, written to a CPLEX-LP text file (readable,
easy to debug, every variable/constraint has a meaningful name) and then solved
by reading that file into Gurobi or HiGHS.

    solver="gurobi" : gurobipy (academic licence needed for big models; the pip
                      licence is limited to 2000 variables / 2000 constraints)
    solver="highs"  : HiGHS (open source, no size limit)
    solver="auto"   : Gurobi, falling back to HiGHS if the licence is too small
"""
from __future__ import annotations

import math
import re
import time
from dataclasses import dataclass, field
from pathlib import Path

_NAME_OK = re.compile(r"^[A-Za-z][A-Za-z0-9_]*$")


@dataclass
class Solution:
    status: str                       # "optimal", "time_limit", "infeasible", "error", ...
    objective: float | None
    values: dict[str, float]
    runtime: float                    # solver wall time [s]
    gap: float | None
    solver: str
    message: str = ""

    @property
    def has_solution(self) -> bool:
        return bool(self.values)

    def __getitem__(self, name: str) -> float:
        return self.values[name]


@dataclass
class LPModel:
    name: str = "model"
    sense: str = "min"
    vars: dict[str, tuple[float, float, str]] = field(default_factory=dict)  # name -> (lb, ub, "C"/"B"/"I")
    cons: list[tuple[str, dict[str, float], str, float]] = field(default_factory=list)
    obj: dict[str, float] = field(default_factory=dict)
    obj_const: float = 0.0
    _con_names: set = field(default_factory=set)

    # ---------------------------------------------------------- building
    def add_var(self, name: str, lb: float = 0.0, ub: float = math.inf, vtype: str = "C") -> str:
        if not _NAME_OK.match(name):
            raise ValueError(f"bad variable name {name!r}")
        if name in self.vars:
            raise ValueError(f"duplicate variable {name!r}")
        if vtype == "B":
            lb, ub = 0.0, 1.0
        self.vars[name] = (lb, ub, vtype)
        return name

    def add_constr(self, name: str, terms, sense: str, rhs: float) -> None:
        """terms: dict {var: coef} or iterable of (coef, var). sense: '<=', '>=', '='."""
        if not _NAME_OK.match(name):
            raise ValueError(f"bad constraint name {name!r}")
        if name in self._con_names:
            raise ValueError(f"duplicate constraint {name!r}")
        if sense not in ("<=", ">=", "="):
            raise ValueError(sense)
        lin = self._collect(terms)
        if not lin:
            raise ValueError(f"constraint {name!r} has no variables")
        self._con_names.add(name)
        self.cons.append((name, lin, sense, float(rhs)))

    def set_objective(self, terms, const: float = 0.0, sense: str = "min") -> None:
        self.obj = self._collect(terms)
        self.obj_const = float(const)
        self.sense = sense

    def _collect(self, terms) -> dict[str, float]:
        items = terms.items() if isinstance(terms, dict) else ((v, c) for c, v in terms)
        lin: dict[str, float] = {}
        for v, c in items:
            if v not in self.vars:
                raise KeyError(f"unknown variable {v!r}")
            lin[v] = lin.get(v, 0.0) + float(c)
        return {v: c for v, c in lin.items() if c != 0.0}

    @property
    def n_vars(self) -> int:
        return len(self.vars)

    @property
    def n_cons(self) -> int:
        return len(self.cons)

    # ---------------------------------------------------------- LP file
    @staticmethod
    def _fmt(c: float) -> str:
        return f"{c:.12g}"

    def _expr(self, lin: dict[str, float], per_line: int = 6) -> str:
        parts = [f"{'-' if c < 0 else '+'} {self._fmt(abs(c))} {v}" for v, c in lin.items()]
        lines = [" ".join(parts[k:k + per_line]) for k in range(0, len(parts), per_line)]
        return "\n   ".join(lines)

    def write_lp(self, path: str | Path) -> Path:
        path = Path(path)
        path.parent.mkdir(parents=True, exist_ok=True)
        out = [f"\\ Model {self.name}",
               f"\\ {self.n_vars} variables, {self.n_cons} constraints, objective constant {self.obj_const}",
               "Minimize" if self.sense == "min" else "Maximize",
               f" obj: {self._expr(self.obj) if self.obj else '0 ' + next(iter(self.vars))}",
               "Subject To"]
        for name, lin, sense, rhs in self.cons:
            out.append(f" {name}: {self._expr(lin)} {sense} {self._fmt(rhs)}")
        out.append("Bounds")
        for v, (lb, ub, vt) in self.vars.items():
            if vt == "B":
                continue
            lo = "-inf" if lb == -math.inf else self._fmt(lb)
            hi = "+inf" if ub == math.inf else self._fmt(ub)
            out.append(f" {lo} <= {v} <= {hi}")
        bins = [v for v, (_, _, vt) in self.vars.items() if vt == "B"]
        ints = [v for v, (_, _, vt) in self.vars.items() if vt == "I"]
        if bins:
            out.append("Binaries")
            out += [" " + " ".join(bins[k:k + 8]) for k in range(0, len(bins), 8)]
        if ints:
            out.append("Generals")
            out += [" " + " ".join(ints[k:k + 8]) for k in range(0, len(ints), 8)]
        out.append("End")
        path.write_text("\n".join(out) + "\n", encoding="ascii")
        return path

    # ---------------------------------------------------------- solving
    def solve(self, lp_path: str | Path, solver: str = "auto", time_limit: float | None = None,
              verbose: bool = False) -> Solution:
        self.write_lp(lp_path)
        if solver in ("auto", "gurobi"):
            sol = _solve_gurobi(lp_path, time_limit, verbose)
            if sol.status == "size_limit" and solver == "auto":
                sol = _solve_highs(lp_path, time_limit, verbose)
                sol.message = "Gurobi licence too small -> solved with HiGHS"
        elif solver == "highs":
            sol = _solve_highs(lp_path, time_limit, verbose)
        else:
            raise ValueError(solver)
        if sol.objective is not None:
            sol.objective += self.obj_const
        return sol


def _solve_gurobi(lp_path, time_limit, verbose) -> Solution:
    import gurobipy as gp
    from gurobipy import GRB

    t0 = time.perf_counter()
    env = gp.Env(empty=True)
    env.setParam("OutputFlag", int(verbose))
    env.start()
    m = gp.read(str(lp_path), env)
    if time_limit:
        m.Params.TimeLimit = time_limit
    try:
        m.optimize()
    except gp.GurobiError as e:
        if e.errno == 10010:  # model too large for size-limited licence
            return Solution("size_limit", None, {}, time.perf_counter() - t0, None, "gurobi", str(e))
        raise
    status = {GRB.OPTIMAL: "optimal", GRB.INFEASIBLE: "infeasible", GRB.INF_OR_UNBD: "infeasible",
              GRB.TIME_LIMIT: "time_limit", GRB.UNBOUNDED: "unbounded"}.get(m.Status, f"gurobi_status_{m.Status}")
    if m.SolCount > 0:
        values = {v.VarName: v.X for v in m.getVars()}
        obj, gap = m.ObjVal, m.MIPGap
    else:
        values, obj, gap = {}, None, None
    sol = Solution(status, obj, values, m.Runtime, gap, "gurobi")
    m.dispose()
    env.dispose()
    return sol


def _solve_highs(lp_path, time_limit, verbose) -> Solution:
    import highspy

    h = highspy.Highs()
    h.setOptionValue("output_flag", bool(verbose))
    if time_limit:
        h.setOptionValue("time_limit", float(time_limit))
    h.readModel(str(lp_path))
    h.run()
    ms = h.getModelStatus()
    S = highspy.HighsModelStatus
    status = {S.kOptimal: "optimal", S.kInfeasible: "infeasible", S.kTimeLimit: "time_limit",
              S.kUnbounded: "unbounded", S.kUnboundedOrInfeasible: "infeasible"}.get(ms, h.modelStatusToString(ms))
    info = h.getInfo()
    has_sol = info.primal_solution_status == 2  # kSolutionStatusFeasible
    if has_sol:
        names = h.getLp().col_names_
        values = dict(zip(names, h.getSolution().col_value))
        obj, gap = info.objective_function_value, info.mip_gap
    else:
        values, obj, gap = {}, None, None
    return Solution(status, obj, values, h.getRunTime(), gap, "highs")
