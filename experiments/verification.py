"""Verification: small instances whose correct answer is known by hand.

    python -m experiments.verification

Each case targets one constraint (group). The MILP result is compared with the
hand-calculated expectation AND checked by the independent checker (src/checks.py).
Output: results/verification/verification_summary.xlsx, one .lp/.xlsx per case, timeline plots.
"""
from __future__ import annotations

import sys
from pathlib import Path

import pandas as pd

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from src.data_io import OPS, RESULTS, Flight, Instance, load_separation, save_instance  # noqa: E402
from src.plots import plan_rows, plot_timelines  # noqa: E402
from src.runner import run  # noqa: E402

OUT = RESULTS / "verification"
SEP = load_separation("table1_published")  # verification uses Table 1 as published


def make(name, flights, runways=("R1",), closed_arr=(), closed_dep=(), dst=0.0, **kw) -> Instance:
    return Instance(name=name, flights=[Flight(*f) for f in flights], runways=list(runways),
                    allow_arr={r: r not in closed_arr for r in runways},
                    allow_dep={r: r not in closed_dep for r in runways},
                    sep=SEP, separation_sheet="table1_published",
                    dst={(a, b): dst for a in OPS for b in OPS}, **kw)


# id, op, wake, est, planned runway
H_S_SAME_TIME = [("A1", "A", "H", 300, "R1"), ("A2", "A", "S", 300, "R1")]

CASES = [
    dict(id="V1", what="no conflict -> zero delay",
         inst=make("V1", [("A1", "A", "M", 300, "R1"), ("A2", "A", "M", 600, "R1")]),
         expect=dict(total_delay=0)),
    dict(id="V2", what="wake sep (14/18): Heavy+Small same ETA, 1 runway. FCFS 174 s (H->S); optimum swaps -> 69 s (S->H)",
         inst=make("V2", H_S_SAME_TIME, mps=1),
         expect=dict(total_delay=69, fcfs_delay=174)),
    dict(id="V3", what="independent runways (dst=0): same pair on 2 runways -> 0 delay",
         inst=make("V3", H_S_SAME_TIME, runways=("R1", "R2")),
         expect=dict(total_delay=0)),
    dict(id="V4", what="correlated runways (dst=58): staggered sep 58 s beats same-runway 69 s",
         inst=make("V4", H_S_SAME_TIME, runways=("R1", "R2"), dst=58.0),
         expect=dict(total_delay=58)),
    dict(id="V5", what="runway closure (10): R2 closed for arrivals -> behaves like single runway (69 s)",
         inst=make("V5", H_S_SAME_TIME, runways=("R1", "R2"), closed_arr=("R2",)),
         expect=dict(total_delay=69, no_arrival_on="R2")),
    dict(id="V6", what="max position shift (13): mps=0 forces FCFS order -> 174 s",
         inst=make("V6", H_S_SAME_TIME, mps=0),
         expect=dict(total_delay=174)),
    dict(id="V7", what="max delay (12): 4 Heavy arrivals same ETA, Del=100 -> infeasible (needs 3x103 s)",
         inst=make("V7", [(f"A{k}", "A", "H", 300, "R1") for k in range(1, 5)], del_a=100),
         expect=dict(status="infeasible")),
    dict(id="V8a", what="non-adjacent separation, reading p-mu: H, S arrivals on R1 + departure on dep-only R2 "
                        "between them -> S first, H +69 s",
         inst=make("V8a", H_S_SAME_TIME + [("D1", "D", "M", 300, "R2")], runways=("R1", "R2"),
                   closed_arr=("R2",)),
         expect=dict(total_delay=69)),
    dict(id="V8b", what="same as V8a with the literal p-1 reading: expected to break separation (checker must flag it)",
         inst=make("V8b", H_S_SAME_TIME + [("D1", "D", "M", 300, "R2")], runways=("R1", "R2"),
                   closed_arr=("R2",)),
         indicator="p-1", expect=dict(violations_expected=True)),
    dict(id="V9", what="CADS-II, runway change costs 300 s taxi > 60 s delay -> both departures stay on R1 (60 s)",
         inst=make("V9", [("D1", "D", "M", 300, "R1"), ("D2", "D", "M", 300, "R1")], runways=("R1", "R2"),
                   utxot={("D1", "R1"): 600, ("D1", "R2"): 900, ("D2", "R1"): 600, ("D2", "R2"): 900}),
         method="CADS-II", expect=dict(total_delay=60, runway_changes=0)),
    dict(id="V10", what="CADS-II with equal taxi times (W=0) -> same as CADS: one departure moves, 0 delay",
         inst=make("V10", [("D1", "D", "M", 300, "R1"), ("D2", "D", "M", 300, "R1")], runways=("R1", "R2"),
                   utxot={("D1", "R1"): 600, ("D1", "R2"): 600, ("D2", "R1"): 600, ("D2", "R2"): 600}),
         method="CADS-II", expect=dict(total_delay=0)),
    dict(id="V11", what="arrival->departure sep (17): Small arrival then Medium departure same time -> 60 s",
         inst=make("V11", [("A1", "A", "S", 300, "R1"), ("D1", "D", "M", 300, "R1")], mps=0),
         expect=dict(total_delay=60)),
    # ---- D_max: the inactive-runway term relaxes only if D_max >= max d_ij (Table 1 max = 174 s)
    dict(id="V12a", what="D_max = max d_ij = 174: Heavy then Small arrival forced (mps=0) on 2 independent "
                         "runways -> 0 s",
         inst=make("V12a", [("A1", "A", "H", 300, "R1"), ("A2", "A", "S", 300, "R2")], runways=("R1", "R2"),
                   mps=0),
         expect=dict(total_delay=0)),
    dict(id="V12b", what="same with the paper's D_max = 172 < 174: PAPER FLAW, spurious 2*174 - 2*172 = 4 s delay",
         inst=make("V12b", [("A1", "A", "H", 300, "R1"), ("A2", "A", "S", 300, "R2")], runways=("R1", "R2"),
                   mps=0, d_max=172),
         expect=dict(total_delay=4)),
    # ---- triangle inequality: Table 1 has H-arr -> dep (60) + dep -> S-arr (112) = 172 < H-arr -> S-arr (174)
    dict(id="V13a", what="triangle inequality, 1 runway, mps=0: H arr, M dep, S arr -> the S arrival must also be "
                         "174 s after the H (look-back over mu) -> 0 + 59 + 172 = 231 s",
         inst=make("V13a", [("A1", "A", "H", 300, "R1"), ("D1", "D", "M", 301, "R1"), ("A2", "A", "S", 302, "R1")],
                   mps=0),
         expect=dict(total_delay=231)),
    dict(id="V13b", what="same with the literal p-1 reading: only adjacent pairs separated -> 229 s, checker must "
                         "flag H->S gap 172 < 174",
         inst=make("V13b", [("A1", "A", "H", 300, "R1"), ("D1", "D", "M", 301, "R1"), ("A2", "A", "S", 302, "R1")],
                   mps=0),
         indicator="p-1", expect=dict(violations_expected=True)),
    # ---- three runways: 'r-1' generalised to 'any other runway r2'
    dict(id="V14a", what="3 independent runways, 3 Heavy arrivals same ETA -> one per runway, 0 s",
         inst=make("V14a", [(f"A{k}", "A", "H", 300, "R1") for k in range(1, 4)], runways=("R1", "R2", "R3")),
         expect=dict(total_delay=0)),
    dict(id="V14b", what="3 correlated runways (dst=30), 3 Heavy arrivals same ETA -> 0 + 30 + 60 = 90 s "
                         "(beats 103 s same-runway)",
         inst=make("V14b", [(f"A{k}", "A", "H", 300, "R1") for k in range(1, 4)], runways=("R1", "R2", "R3"),
                   dst=30.0),
         expect=dict(total_delay=90)),
    dict(id="V14c", what="3 runways, R1 dep-only, R2 arr-only, R3 mixed (ZUTF layout): 2 arrivals + 1 departure "
                         "same time -> A on R2 and R3, D on R1, 0 s",
         inst=make("V14c", [("A1", "A", "M", 300, "R2"), ("A2", "A", "M", 300, "R2"),
                            ("D1", "D", "M", 300, "R1")],
                   runways=("R1", "R2", "R3"), closed_arr=("R1",), closed_dep=("R2",)),
         expect=dict(total_delay=0, no_arrival_on="R1")),
    # ---- MaxSOBT in the CADS-II taxi cost W = max(0, UTXOT_new - UTXOT_planned - MaxSOBT)
    dict(id="V15", what="CADS-II as V9 but MaxSOBT = 250: W = 300 - 250 = 50 < 60 s delay -> one departure "
                        "switches, 0 s",
         inst=make("V15", [("D1", "D", "M", 300, "R1"), ("D2", "D", "M", 300, "R1")], runways=("R1", "R2"),
                   max_sobt=250,
                   utxot={("D1", "R1"): 600, ("D1", "R2"): 900, ("D2", "R1"): 600, ("D2", "R2"): 900}),
         method="CADS-II", expect=dict(total_delay=0, runway_changes=1)),
]


def evaluate(case, res, fcfs) -> tuple[bool, str]:
    exp, s = case["expect"], res["summary"]
    notes = []
    ok = True
    if "status" in exp:
        ok &= s["status"] == exp["status"]
        notes.append(f"status {s['status']} (expected {exp['status']})")
        return ok, "; ".join(notes)
    if exp.get("violations_expected"):
        ok &= s.get("violations", 0) > 0
        notes.append(f"checker found {s.get('violations')} violation(s): {res['violations'][:2]}")
        return ok, "; ".join(notes)
    ok &= s["status"] == "optimal"
    ok &= s["violations"] == 0
    if "total_delay" in exp:
        ok &= abs(s["total_delay"] - exp["total_delay"]) < 1e-6
        notes.append(f"delay {s['total_delay']:g} (expected {exp['total_delay']})")
    if "fcfs_delay" in exp:
        ok &= abs(fcfs["summary"]["total_delay"] - exp["fcfs_delay"]) < 1e-6
        notes.append(f"FCFS {fcfs['summary']['total_delay']:g} (expected {exp['fcfs_delay']})")
    if "runway_changes" in exp:
        ok &= s["runway_changes"] == exp["runway_changes"]
        notes.append(f"runway changes {s['runway_changes']} (expected {exp['runway_changes']})")
    if "no_arrival_on" in exp:
        bad = [r["flight"] for r in res["rows"] if r["op"] == "A" and r["runway"] == exp["no_arrival_on"]]
        ok &= not bad
        notes.append(f"arrivals on {exp['no_arrival_on']}: {bad or 'none'}")
    notes.append(f"checker violations {s['violations']}")
    return ok, "; ".join(notes)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    table = []
    for case in CASES:
        inst, method = case["inst"], case.get("method", "CADS")
        save_instance(inst, OUT / "instances" / inst.name)
        fcfs = run(inst, "FCFS", out_dir=OUT)
        res = run(inst, method, out_dir=OUT, indicator=case.get("indicator", "p-mu"), solver="auto")
        ok, note = evaluate(case, res, fcfs)
        if res["rows"]:
            plot_timelines(inst, {"ETA/ETD": plan_rows(inst), "FCFS": fcfs["rows"], method: res["rows"]},
                           OUT / f"{case['id']}_timeline.png", title=f"{case['id']}: {case['what'][:70]}")
        table.append(dict(case=case["id"], tests=case["what"], method=method,
                          indicator=case.get("indicator", "p-mu"), status=res["summary"]["status"],
                          total_delay=res["summary"].get("total_delay"), result=note,
                          verdict="PASS" if ok else "FAIL"))
        print(f"{case['id']:4s} {'PASS' if ok else 'FAIL'}  {note}")
    df = pd.DataFrame(table)
    df.to_excel(OUT / "verification_summary.xlsx", index=False)
    print(f"\n{(df.verdict == 'PASS').sum()}/{len(df)} passed -> {OUT / 'verification_summary.xlsx'}")


if __name__ == "__main__":
    main()
