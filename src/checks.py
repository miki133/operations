"""Independent feasibility checker.

Recomputes every rule directly from the schedule (not from the MILP), so a bug in
the model formulation shows up here as a violation. Used in verification.
"""
from __future__ import annotations

from .data_io import Instance

# Solvers satisfy big-M constraints only up to their integrality/feasibility tolerances
# (e.g. y = 0.99999 gives t = 368.9999 instead of 369), so allow 0.01 s.
TOL = 1e-2


def check_schedule(inst: Instance, rows: list[dict], check_window: bool = True,
                   check_shift: bool = True) -> list[str]:
    v: list[str] = []
    ids = [r["flight"] for r in rows]
    if sorted(ids) != sorted(f.id for f in inst.flights):
        v.append(f"flights scheduled {sorted(ids)} != instance flights")
        return v

    for row in rows:
        f = inst.flight(row["flight"])
        if row["runway"] not in inst.runways:
            v.append(f"{f.id}: unknown runway {row['runway']}")
        elif not inst.allowed(f, row["runway"]):
            v.append(f"{f.id}: runway {row['runway']} closed for {'arrivals' if f.op == 'A' else 'departures'}")
        if row["time"] < f.est - TOL:
            v.append(f"{f.id}: time {row['time']:.1f} before estimate {f.est:.1f}")
        if check_window and row["time"] > f.est + inst.max_delay(f) + TOL:
            v.append(f"{f.id}: delay {row['time'] - f.est:.1f} > max delay {inst.max_delay(f):.1f}")
        if check_shift and abs(row["shift"]) > inst.mps:
            v.append(f"{f.id}: position shift {row['shift']} > mps {inst.mps}")

    # pairwise separation, in time order (ties broken by slot)
    seq = sorted(rows, key=lambda r: (r["time"], r["slot"]))
    for a in range(len(seq)):
        for b in range(a + 1, len(seq)):
            lead, foll = inst.flight(seq[a]["flight"]), inst.flight(seq[b]["flight"])
            gap = seq[b]["time"] - seq[a]["time"]
            if seq[a]["runway"] == seq[b]["runway"]:
                need, kind = inst.d(lead, foll), "wake"
            else:
                need, kind = inst.dst_val(lead, foll), "staggered"
            if gap < need - TOL:
                v.append(f"{kind} sep {lead.id}->{foll.id} ({seq[a]['runway']}->{seq[b]['runway']}): "
                         f"gap {gap:.1f} < {need:.1f}")
    return v
