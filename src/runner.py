"""Run one method (FCFS, CADS or CADS-II) on one instance, compute the paper's metrics, save outputs."""
from __future__ import annotations

from pathlib import Path

import pandas as pd

from .checks import check_schedule
from .data_io import RESULTS, Instance
from .fcfs import fcfs_schedule
from .model import build_cads, extract_schedule


def metrics(inst: Instance, rows: list[dict]) -> dict:
    delays = [r["delay"] for r in rows]
    shifts = [abs(r["shift"]) for r in rows]
    out = dict(total_delay=round(sum(delays), 3), max_delay=round(max(delays), 3),
               max_dev=max(shifts), avg_dev=round(sum(shifts) / len(shifts), 3),
               runway_changes=sum(1 for r in rows if r["planned_runway"] and r["runway"] != r["planned_runway"]))
    if inst.utxot:
        out["total_utxot_dep"] = sum(inst.utxot[(r["flight"], r["runway"])] for r in rows if r["op"] == "D")
    return out


def run(inst: Instance, method: str = "CADS", out_dir: str | Path | None = None, solver: str = "auto",
        time_limit: float | None = 300, indicator: str = "p-mu", tag: str = "") -> dict:
    """Returns dict(summary=..., rows=[...], violations=[...]). Writes .lp and .xlsx if out_dir is given."""
    out_dir = Path(out_dir) if out_dir else RESULTS / "scratch"
    out_dir.mkdir(parents=True, exist_ok=True)
    label = f"{inst.name}_{method}_mps{inst.mps}{('_' + tag) if tag else ''}"

    summary = dict(instance=inst.name, method=method, mps=inst.mps, n=inst.n, runways=len(inst.runways),
                   indicator=indicator if method != "FCFS" else "", sep_table=inst.separation_sheet)
    if method == "FCFS":
        rows = fcfs_schedule(inst)
        summary.update(status="heuristic", solver="", runtime=0.0, gap=None, objective=None,
                       n_vars=None, n_cons=None)
        violations = check_schedule(inst, rows, check_window=False, check_shift=False)
    else:
        model = build_cads(inst, variant=method, indicator=indicator)
        sol = model.solve(out_dir / f"{label}.lp", solver=solver, time_limit=time_limit)
        summary.update(status=sol.status, solver=sol.solver, runtime=round(sol.runtime, 3), gap=sol.gap,
                       objective=None if sol.objective is None else round(sol.objective, 3),
                       n_vars=model.n_vars, n_cons=model.n_cons)
        if not sol.has_solution:
            summary["violations"] = None
            return dict(summary=summary, rows=[], violations=[])
        rows = extract_schedule(inst, sol.values)
        violations = check_schedule(inst, rows)

    summary.update(metrics(inst, rows))
    summary["violations"] = len(violations)
    with pd.ExcelWriter(out_dir / f"{label}.xlsx") as xw:
        pd.DataFrame([summary]).T.rename(columns={0: "value"}).to_excel(xw, sheet_name="summary")
        pd.DataFrame(rows).to_excel(xw, sheet_name="schedule", index=False)
        pd.DataFrame({"violation": violations}).to_excel(xw, sheet_name="violations", index=False)
    return dict(summary=summary, rows=rows, violations=violations)
