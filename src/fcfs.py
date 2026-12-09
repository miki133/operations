"""First-come-first-served baseline.

Aircraft are handled in order of estimated time (ETA/ETD) and each one gets the
earliest time that is
  * not before its ETA/ETD,
  * at least d(lead, f) after every earlier aircraft on the same runway,
  * at least dst(lead, f) after every earlier aircraft on another runway (only if dst > 0).
Each aircraft uses its planned runway; if it has none, the allowed runway that gives
the earliest time is chosen. There is no max-delay limit (FCFS may exceed Del).
"""
from __future__ import annotations

from .data_io import Instance


def fcfs_schedule(inst: Instance) -> list[dict]:
    done: list[dict] = []
    for pos, f in enumerate(inst.fcfs_order(), start=1):
        if f.planned_runway is not None:
            if not inst.allowed(f, f.planned_runway):
                raise ValueError(f"{f.id}: planned runway {f.planned_runway} not allowed for op {f.op}")
            candidates = [f.planned_runway]
        else:
            candidates = [r for r in inst.runways if inst.allowed(f, r)]
        best = None
        for r in candidates:
            t = f.est
            for row in done:
                lead = inst.flight(row["flight"])
                if row["runway"] == r:
                    t = max(t, row["time"] + inst.d(lead, f))
                else:
                    dst = inst.dst_val(lead, f)
                    if dst > 0:
                        t = max(t, row["time"] + dst)
            if best is None or t < best[1]:
                best = (r, t)
        r, t = best
        done.append(dict(slot=pos, flight=f.id, op=f.op, wake=f.wake, est=f.est, runway=r, time=t,
                         delay=t - f.est, fcfs_pos=pos, shift=0, planned_runway=f.planned_runway))
    return done
