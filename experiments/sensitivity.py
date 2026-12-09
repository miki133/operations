"""Sensitivity analysis: sweep one parameter at a time on generated instances.

    python -m experiments.sensitivity --list
    python -m experiments.sensitivity mps density            # selected sweeps
    python -m experiments.sensitivity all --n 12 --seeds 0 1 2
    python -m experiments.sensitivity dst --solver highs --time-limit 120

For each sweep: results/sensitivity/<sweep>.xlsx (every run) and <sweep>_*.png (means over seeds).
NOTE: with the size-limited pip Gurobi licence most multi-runway models fall back to HiGHS, which is
much slower. Install the Gurobi academic licence before running the full analysis.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import pandas as pd

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from src.data_io import RESULTS  # noqa: E402
from src.generator import generate  # noqa: E402
from src.plots import plot_sweep  # noqa: E402
from src.runner import run  # noqa: E402

OUT = RESULTS / "sensitivity"
BASE_MIX = {"S": 0.18, "M": 0.58, "L": 0.11, "H": 0.13}


def heavy_mix(h):
    rest = {k: v for k, v in BASE_MIX.items() if k != "H"}
    s = sum(rest.values())
    return {**{k: v / s * (1 - h) for k, v in rest.items()}, "H": h}


# name -> (label, values, instance builder(value, seed, args), methods, layout override)
SWEEPS = {
    "mps": ("max position shift mps", [0, 1, 2, 3, 4],
            lambda v, s, a: generate(n=a.n, layout=a.layout, seed=s, mps=v), ["FCFS", "CADS"], None),
    "density": ("traffic density [operations/min]", [0.5, 0.75, 1.0, 1.5, 2.0, 2.5],
                lambda v, s, a: generate(n=a.n, layout=a.layout, seed=s, ops_per_min=v, mps=a.mps),
                ["FCFS", "CADS"], None),
    "dst": ("staggered separation dst [s]", [0, 15, 30, 45, 58, 75, 90, 120],
            lambda v, s, a: generate(n=a.n, layout="ZPPP", seed=s, dst=v, mps=a.mps), ["FCFS", "CADS"], "ZPPP"),
    "sep_scale": ("wake separation scale factor (x Table 1)", [0.8, 0.9, 1.0, 1.1, 1.25, 1.5],
                  lambda v, s, a: generate(n=a.n, layout=a.layout, seed=s, sep_scale=v, mps=a.mps),
                  ["FCFS", "CADS"], None),
    "heavy": ("share of Heavy aircraft", [0.0, 0.1, 0.2, 0.3, 0.4, 0.5],
              lambda v, s, a: generate(n=a.n, layout=a.layout, seed=s, wake_mix=heavy_mix(v), mps=a.mps),
              ["FCFS", "CADS"], None),
    "max_delay": ("max delay Del_a = Del_d [s]", [100, 200, 300, 500, 700, 900],
                  lambda v, s, a: generate(n=a.n, layout=a.layout, seed=s, del_a=v, del_d=v, mps=a.mps,
                                           ops_per_min=1.5),
                  ["CADS"], None),
    "taxi_weight": ("CADS-II taxi-cost weight", [0, 0.25, 0.5, 1, 2, 4],
                    lambda v, s, a: generate(n=a.n, layout="ZPPP", seed=s, taxi_weight=v, mps=a.mps),
                    ["CADS-II"], "ZPPP"),
    "n": ("number of aircraft N", [6, 8, 10, 12, 14, 16],
          lambda v, s, a: generate(n=int(v), layout=a.layout, seed=s, mps=a.mps), ["FCFS", "CADS"], None),
}


def run_sweep(name, args) -> pd.DataFrame:
    label, values, build, methods, _ = SWEEPS[name]
    rows = []
    for v in values:
        for seed in args.seeds:
            inst = build(v, seed, args)
            for method in methods:
                res = run(inst, method, out_dir=OUT / "runs" / name, solver=args.solver,
                          time_limit=args.time_limit, tag=f"{name}{v}")
                s = res["summary"]
                rows.append(dict(sweep=name, value=v, seed=seed, method=method, status=s["status"],
                                 solver=s.get("solver"), runtime=s.get("runtime"), total_delay=s.get("total_delay"),
                                 max_delay=s.get("max_delay"), avg_dev=s.get("avg_dev"),
                                 runway_changes=s.get("runway_changes"), total_utxot_dep=s.get("total_utxot_dep"),
                                 n_cons=s.get("n_cons"), violations=s.get("violations")))
                print(f"{name}={v} seed={seed} {method:7s} {s['status']:10s} delay={s.get('total_delay')} "
                      f"t={s.get('runtime')}s")
    df = pd.DataFrame(rows)
    df.to_excel(OUT / f"{name}.xlsx", index=False)
    _plot(name, label, df)
    return df


def _stats(df, col):
    """Mean, min and max of `col` over seeds, one row per swept value, columns <method>, <method>_lo/_hi."""
    g = df.groupby(["value", "method"])[col].agg(["mean", "min", "max"]).unstack("method")
    out = pd.DataFrame({m: g["mean"][m] for m in g["mean"].columns})
    for m in g["mean"].columns:
        out[f"{m}_lo"], out[f"{m}_hi"] = g["min"][m], g["max"][m]
    return out.reset_index()


def _plot(name, label, df):
    piv = _stats(df, "total_delay")
    ms = [m for m in ("FCFS", "CADS", "CADS-II") if m in piv]
    plot_sweep(piv, "value", ms, OUT / f"{name}_total_delay.png", xlabel=label,
               ylabel="total delay [s] (mean, band = min-max over seeds)", title=f"Total delay vs {label}",
               bands={m: (f"{m}_lo", f"{m}_hi") for m in ms})
    if {"FCFS", "CADS"} <= set(df.method):
        w = df.pivot_table(index=["value", "seed"], columns="method", values="total_delay").reset_index()
        w["impr"] = 100 * (w["FCFS"] - w["CADS"]) / w["FCFS"].where(w["FCFS"] > 0)
        imp = w.groupby("value")["impr"].agg(["mean", "min", "max"]).reset_index()
        plot_sweep(imp, "value", ["mean"], OUT / f"{name}_improvement.png", xlabel=label,
                   ylabel="CADS improvement over FCFS [%]", bands={"mean": ("min", "max")})
    opt = df[df.method != "FCFS"]
    rt = _stats(opt, "runtime")
    ms = [m for m in ("CADS", "CADS-II") if m in rt]
    plot_sweep(rt, "value", ms, OUT / f"{name}_runtime.png", xlabel=label, ylabel="solve time [s]",
               logy=True, bands={m: (f"{m}_lo", f"{m}_hi") for m in ms})
    if name == "max_delay":
        feas = opt.assign(feasible=opt.status.isin(["optimal", "time_limit"]).astype(float))
        fp = feas.pivot_table(index="value", values="feasible", aggfunc="mean").reset_index()
        plot_sweep(fp, "value", ["feasible"], OUT / f"{name}_feasible.png", xlabel=label,
                   ylabel="share of feasible instances")
    if name == "taxi_weight":
        tw = opt.groupby("value")[["total_delay", "total_utxot_dep"]].mean().reset_index()
        plot_sweep(tw.sort_values("total_utxot_dep"), "total_utxot_dep", ["total_delay"],
                   OUT / f"{name}_tradeoff.png", xlabel="total departure taxi-out time [s]",
                   ylabel="total runway delay [s]", title="CADS-II trade-off (one point per weight)")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("sweeps", nargs="*", default=[])
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--n", type=int, default=10, help="aircraft per generated instance")
    ap.add_argument("--layout", default="single", choices=["single", "ZPPP", "ZUUU", "ZUTF"])
    ap.add_argument("--mps", type=int, default=2)
    ap.add_argument("--seeds", nargs="*", type=int, default=[0])
    ap.add_argument("--solver", default="auto")
    ap.add_argument("--time-limit", type=float, default=300)
    args = ap.parse_args()
    if args.list or not args.sweeps:
        for k, (label, values, *_rest) in SWEEPS.items():
            print(f"{k:12s} {label}: {values}")
        return
    names = list(SWEEPS) if args.sweeps == ["all"] else args.sweeps
    OUT.mkdir(parents=True, exist_ok=True)
    for name in names:
        run_sweep(name, args)


if __name__ == "__main__":
    main()
