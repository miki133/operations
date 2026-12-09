"""Validation: reproduce instance 5 of the paper (Tables 3-6, Figs. 5, 6, 8).

    python -m experiments.validation                # all airports, mps 2,3,4
    python -m experiments.validation --quick        # mps 2 only
    python -m experiments.validation --airports single ZPPP

Our CADS objective must equal the published optimum (or be higher if a time limit hits),
never lower. CADS-II uses synthetic taxi times, so it is only compared qualitatively.
Output: results/validation/validation_summary.xlsx + timeline plots.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import pandas as pd

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from src.data_io import RESULTS, load_instance  # noqa: E402
from src.plots import plan_rows, plot_timelines  # noqa: E402
from src.runner import run  # noqa: E402

OUT = RESULTS / "validation"

# published total delays for instance 5: (method, mps) -> seconds
PAPER = {
    "single": {("FCFS", 0): 3471, ("CADS", 2): 2931, ("CADS", 3): 2891, ("CADS", 4): 2804},
    "ZPPP": {("FCFS", 0): 547, ("CADS", 2): 441, ("CADS", 3): 427, ("CADS", 4): 427,
             ("CADS-II", 2): 472, ("CADS-II", 3): 472, ("CADS-II", 4): 472},
    "ZUTF": {("FCFS", 0): 335, ("CADS", 2): 55, ("CADS", 3): 55, ("CADS", 4): 55,
             ("CADS-II", 2): 85, ("CADS-II", 3): 85, ("CADS-II", 4): 85},
    # ZUUU: flight data for this airport is not printed (Fig. 7 duplicates Fig. 5); we assume the Fig. 5 data
    "ZUUU": {("FCFS", 0): 2236, ("CADS", 2): 825, ("CADS", 3): 764, ("CADS", 4): 764,
             ("CADS-II", 2): 825, ("CADS-II", 3): 764, ("CADS-II", 4): 764},
}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--airports", nargs="*", default=list(PAPER))
    ap.add_argument("--mps", nargs="*", type=int, default=[2, 3, 4])
    ap.add_argument("--quick", action="store_true", help="mps 2 only")
    ap.add_argument("--solver", default="auto")
    ap.add_argument("--time-limit", type=float, default=600)
    args = ap.parse_args()
    mps_list = [2] if args.quick else args.mps

    OUT.mkdir(parents=True, exist_ok=True)
    rows = []
    for ap_name in args.airports:
        inst = load_instance(f"instance5_{ap_name}")
        methods = ["CADS"] if len(inst.runways) == 1 else ["CADS", "CADS-II"]
        fcfs = run(inst, "FCFS", out_dir=OUT)
        rows.append(_row(ap_name, fcfs, PAPER[ap_name].get(("FCFS", 0))))
        print(_fmt(rows[-1]))
        for mps in mps_list:
            panels = {"ETA/ETD": plan_rows(inst), "FCFS": fcfs["rows"]}
            for method in methods:
                res = run(inst.with_(mps=mps), method, out_dir=OUT, solver=args.solver,
                          time_limit=args.time_limit)
                rows.append(_row(ap_name, res, PAPER[ap_name].get((method, mps))))
                print(_fmt(rows[-1]))
                if res["rows"]:
                    panels[f"{method} (mps={mps})"] = res["rows"]
            plot_timelines(inst, panels, OUT / f"{ap_name}_mps{mps}_timeline.png",
                           title=f"Instance 5, {ap_name}, mps={mps}")
    df = pd.DataFrame(rows)
    df.to_excel(OUT / "validation_summary.xlsx", index=False)
    print(f"\n-> {OUT / 'validation_summary.xlsx'}")


def _row(ap_name, res, paper):
    s = res["summary"]
    ours = s.get("total_delay")
    if paper is None or ours is None:
        verdict = "n/a"
    elif s["method"] == "CADS-II":
        verdict = "qualitative only (synthetic UTXOT)"
    elif abs(ours - paper) < 0.5:
        verdict = "MATCH"
    elif ours > paper and s["status"] == "time_limit":
        verdict = "not converged (time limit)"
    elif ours < paper and s["method"] == "CADS":
        verdict = "LOWER than published optimum -> check model/data"
    else:
        verdict = "DIFFERENT"
    return dict(airport=ap_name, method=s["method"], mps=s["mps"] if s["method"] != "FCFS" else "",
                status=s["status"], solver=s.get("solver"), runtime_s=s.get("runtime"),
                total_delay=ours, paper_total_delay=paper, max_delay=s.get("max_delay"),
                max_dev=s.get("max_dev"), avg_dev=s.get("avg_dev"), runway_changes=s.get("runway_changes"),
                total_utxot_dep=s.get("total_utxot_dep"), violations=s.get("violations"), verdict=verdict)


def _fmt(r):
    return (f"{r['airport']:6s} {r['method']:7s} mps={str(r['mps']):2s} {r['status']:10s} "
            f"delay={r['total_delay']} paper={r['paper_total_delay']} t={r['runtime_s']}s  {r['verdict']}")


if __name__ == "__main__":
    main()
