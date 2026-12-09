"""CADS / CADS-II MILP (Xia et al., JAIS 2026, Eqs. 2-17).

Variable names in the LP file
    ya_<f>_p<k>   binary  arrival f occupies sequence slot k         (ya_{f,p})
    yd_<f>_p<k>   binary  departure f occupies sequence slot k       (yd_{f,p})
    psia_<f>_<r>  binary  arrival f uses runway r                    (Psi a_{f,r})
    psid_<f>_<r>  binary  departure f uses runway r                  (Psi d_{f,r})
    t_p<k>        cont.   scheduled time of slot k                   (t_p)

Constraint names
    count_arr, count_dep                       (4), (5)
    one_slot_<f>                               (6)
    one_ac_p<k>                                (7)
    rwy_<f>                                    (8), (9)
    closed_arr_<r>, closed_dep_<r>             (10)
    earliest_p<k>, latest_p<k>                 (11), (12)
    max_shift_<f>                              (13)
    sep_<XY>_p<k>_q<q>_<i>_<j>_<r>_<r2>        (14)-(17), X = op of leading j, Y = op of following i
    sep_<XY>_p<k>_q<q>_<i>_<j>                 (18)-(21), single-runway form

Interpretation choices (see PROJECT_OUTLINE.md, section 2):
  * indicator="p-mu" (default): the separation indicator pairs slot p with slot p-mu, so every
    earlier aircraft is separated (needed on multi-runway systems where same-runway aircraft are
    not adjacent in the global sequence). indicator="p-1" is the literal reading (adjacent only).
  * runway r-1 in (14)-(17) is generalised to "any other runway r2".
  * Psi variables always take the op-type of the aircraft they belong to.
  * Constraints whose indicator can never be 1 because of the mps window are not generated: for
    those the right-hand side is <= t_{p-mu}, which the active constraints already imply.
"""
from __future__ import annotations

from .data_io import Flight, Instance
from .lpmodel import LPModel


def yname(f: Flight, p: int) -> str:
    return f"y{'a' if f.op == 'A' else 'd'}_{f.id}_p{p}"


def psiname(f: Flight, r: str) -> str:
    return f"psi{'a' if f.op == 'A' else 'd'}_{f.id}_{r}"


def tname(p: int) -> str:
    return f"t_p{p}"


def build_cads(inst: Instance, variant: str = "CADS", indicator: str = "p-mu") -> LPModel:
    if variant not in ("CADS", "CADS-II"):
        raise ValueError(variant)
    if indicator not in ("p-mu", "p-1"):
        raise ValueError(indicator)

    F, R, N = inst.flights, inst.runways, inst.n
    P = range(1, N + 1)
    Fa, Fd = inst.arrivals, inst.departures
    m = LPModel(name=f"{inst.name}_{variant}")

    # ------------------------------------------------------------------ variables
    t_ub = max(f.est + inst.max_delay(f) for f in F)
    for f in F:
        for p in P:
            m.add_var(yname(f, p), vtype="B")
        for r in R:
            m.add_var(psiname(f, r), vtype="B")
    for p in P:
        m.add_var(tname(p), lb=0.0, ub=t_ub)

    # ------------------------------------------------------------------ objective (2) / (3)
    # sum_p ( t_p - sum_f (ya_{f,p} Eta_f + yd_{f,p} Etd_f) )
    obj = {tname(p): 1.0 for p in P}
    for f in F:
        for p in P:
            obj[yname(f, p)] = -f.est
    if variant == "CADS-II":
        # - sum_{fd} sum_r Psi d_{fd,r} * IntPsi d_{fd,r} * taxi_weight * sum_{i != r} alpha_i W_{i,fd,r}
        Rd = [r for r in R if inst.allow_dep[r]]
        for f in Fd:
            r0 = f.planned_runway
            others = [i for i in Rd if i != r0]
            if r0 not in Rd or not others:
                continue
            alpha = 1.0 / len(others)                    # equal weights, sum alpha_i = 1
            reward = inst.taxi_weight * sum(alpha * inst.taxi_cost(f, r0, i) for i in others)
            if reward:
                obj[psiname(f, r0)] = obj.get(psiname(f, r0), 0.0) - reward
    m.set_objective(obj)

    # ------------------------------------------------------------------ assignment constraints
    if Fa:
        m.add_constr("count_arr", [(1, yname(f, p)) for f in Fa for p in P], "=", len(Fa))       # (4)
    if Fd:
        m.add_constr("count_dep", [(1, yname(f, p)) for f in Fd for p in P], "=", len(Fd))       # (5)
    for f in F:                                                                                   # (6)
        m.add_constr(f"one_slot_{f.id}", [(1, yname(f, p)) for p in P], "=", 1)
    for p in P:                                                                                   # (7)
        m.add_constr(f"one_ac_p{p}", [(1, yname(f, p)) for f in F], "=", 1)
    for f in F:                                                                                   # (8), (9)
        m.add_constr(f"rwy_{f.id}", [(1, psiname(f, r)) for r in R] + [(-1, yname(f, p)) for p in P], "=", 0)
    for r in R:                                                                                   # (10)
        if not inst.allow_arr[r] and Fa:
            m.add_constr(f"closed_arr_{r}", [(1, psiname(f, r)) for f in Fa], "=", 0)
        if not inst.allow_dep[r] and Fd:
            m.add_constr(f"closed_dep_{r}", [(1, psiname(f, r)) for f in Fd], "=", 0)

    # ------------------------------------------------------------------ time windows (11), (12)
    for p in P:
        m.add_constr(f"earliest_p{p}", [(1, tname(p))] + [(-f.est, yname(f, p)) for f in F], ">=", 0)
        m.add_constr(f"latest_p{p}",
                     [(1, tname(p))] + [(-(f.est + inst.max_delay(f)), yname(f, p)) for f in F], "<=", 0)

    # ------------------------------------------------------------------ max position shift (13)
    win = {f.id: inst.slot_window(f) for f in F}
    for f in F:
        m.add_constr(f"max_shift_{f.id}", [(1, yname(f, p)) for p in win[f.id]], "=", 1)

    # ------------------------------------------------------------------ wake / staggered separation (14)-(21)
    Dmax = inst.D_max
    single = len(R) == 1
    for p in range(2, N + 1):
        mus = range(1, p) if indicator == "p-mu" else [1]
        for mu in mus:
            q_time = p - mu                                   # slot whose time is used (t_{p-mu})
            q_ind = q_time if indicator == "p-mu" else p - 1  # slot used in the indicator
            for i in F:                       # i = following aircraft (in slot p)
                if p not in win[i.id]:
                    continue
                for j in F:                   # j = leading aircraft (in slot q_ind)
                    if j is i or q_ind not in win[j.id]:
                        continue
                    d = inst.d(lead=j, follow=i)
                    fam = f"sep_{j.op}{i.op}_p{p}_q{q_time}_{i.id}_{j.id}"
                    if single:
                        # t_p >= t_{p-mu} + (y_{i,p} + y_{j,q} - 1) d_ij
                        m.add_constr(fam, [(1, tname(p)), (-1, tname(q_time)),
                                           (-d, yname(i, p)), (-d, yname(j, q_ind))], ">=", -d)
                        continue
                    dst = inst.dst_val(lead=j, follow=i)
                    for r in R:
                        for r2 in R:
                            if r2 == r:
                                continue
                            # t_p >= t_q + s(d+dst) + Psi_{i,r}(d-dst) + Psi_{j,r} d
                            #        + Psi_{j,r2}(2d + dst - 2Dmax) - 2d,      s = y_{i,p} + y_{j,q} - 1
                            terms = [(1, tname(p)), (-1, tname(q_time)),
                                     (-(d + dst), yname(i, p)), (-(d + dst), yname(j, q_ind)),
                                     (-(d - dst), psiname(i, r)), (-d, psiname(j, r)),
                                     (-(2 * d + dst - 2 * Dmax), psiname(j, r2))]
                            m.add_constr(f"{fam}_{r}_{r2}", terms, ">=", -(d + dst) - 2 * d)
        if indicator == "p-1":
            m.add_constr(f"order_p{p}", [(1, tname(p)), (-1, tname(p - 1))], ">=", 0)
    return m


def extract_schedule(inst: Instance, values: dict[str, float]) -> list[dict]:
    """Turn solver values into one row per flight (sorted by slot)."""
    pos0 = inst.fcfs_position()
    rows = []
    for p in range(1, inst.n + 1):
        f = next(f for f in inst.flights if values.get(yname(f, p), 0.0) > 0.5)
        r = next(r for r in inst.runways if values.get(psiname(f, r), 0.0) > 0.5)
        t = values[tname(p)]
        rows.append(dict(slot=p, flight=f.id, op=f.op, wake=f.wake, est=f.est, runway=r,
                         time=round(t, 6), delay=round(t - f.est, 6), fcfs_pos=pos0[f.id],
                         shift=p - pos0[f.id], planned_runway=f.planned_runway))
    return rows
