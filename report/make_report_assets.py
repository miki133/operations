"""Generate LaTeX tables for the report from the result files.

    python report/make_report_assets.py

Writes report/tables/*.tex (included by report/main.tex).
"""
from __future__ import annotations

import sys
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from src.data_io import RESULTS, load_instance  # noqa: E402
from src.model import build_cads  # noqa: E402

TAB = ROOT / "report" / "tables"
TAB.mkdir(parents=True, exist_ok=True)
AIRPORT = {"single": "Single runway", "ZPPP": "ZPPP (independent)", "ZUTF": "ZUTF (3 runways)",
           "ZUUU": "ZUUU (correlated)"}


def fmt(x, nd=0):
    if x is None or (isinstance(x, float) and pd.isna(x)):
        return "--"
    return f"{x:,.{nd}f}".replace(",", "\\,")


def model_size():
    lines = [r"\begin{tabular}{lrrrrrrr}", r"\toprule",
             r" & & \multicolumn{2}{c}{$mps=2$} & \multicolumn{2}{c}{$mps=3$} & \multicolumn{2}{c}{$mps=4$}\\",
             r"\cmidrule(lr){3-4}\cmidrule(lr){5-6}\cmidrule(lr){7-8}",
             r"Instance 5 & $|R|$ & vars & constr. & vars & constr. & vars & constr.\\", r"\midrule"]
    for ap in AIRPORT:
        inst = load_instance(f"instance5_{ap}")
        cells = []
        for mps in (2, 3, 4):
            m = build_cads(inst.with_(mps=mps))
            cells += [fmt(m.n_vars), fmt(m.n_cons)]
        lines.append(f"{AIRPORT[ap]} & {len(inst.runways)} & " + " & ".join(cells) + r"\\")
    lines += [r"\bottomrule", r"\end{tabular}"]
    (TAB / "model_size.tex").write_text("\n".join(lines) + "\n")


PAPER = {  # published total delays for instance 5: (airport, method, mps) -> s
    ("single", "FCFS", 0): 3471, ("single", "CADS", 2): 2931, ("single", "CADS", 3): 2891, ("single", "CADS", 4): 2804,
    ("ZPPP", "FCFS", 0): 547, ("ZPPP", "CADS", 2): 441, ("ZPPP", "CADS", 3): 427, ("ZPPP", "CADS", 4): 427,
    ("ZPPP", "CADS-II", 2): 472, ("ZPPP", "CADS-II", 3): 472, ("ZPPP", "CADS-II", 4): 472,
    ("ZUTF", "FCFS", 0): 335, ("ZUTF", "CADS", 2): 55, ("ZUTF", "CADS", 3): 55, ("ZUTF", "CADS", 4): 55,
    ("ZUTF", "CADS-II", 2): 85, ("ZUTF", "CADS-II", 3): 85, ("ZUTF", "CADS-II", 4): 85,
    ("ZUUU", "FCFS", 0): 2236, ("ZUUU", "CADS", 2): 825, ("ZUUU", "CADS", 3): 764, ("ZUUU", "CADS", 4): 764,
    ("ZUUU", "CADS-II", 2): 825, ("ZUUU", "CADS-II", 3): 764, ("ZUUU", "CADS-II", 4): 764,
}


def collect_validation_runs() -> pd.DataFrame:
    """One row per (airport, method, mps) from the per-run workbooks. results/validation/ wins over
    results/scratch/ (scratch only holds early single-runway mps 3/4 runs). Missing runs -> status 'not run'."""
    found = {}
    for folder in (RESULTS / "scratch", RESULTS / "validation"):
        for p in folder.glob("instance5_*_*_mps*.xlsx"):
            ap = p.stem.split("_")[1]
            if folder.name == "scratch" and ap != "single":
                continue  # scratch ZUUU/ZPPP runs used superseded input data
            s = pd.read_excel(p, sheet_name="summary", index_col=0)["value"]
            method = s["method"]
            mps = 0 if method == "FCFS" else int(s["mps"])
            found[(ap, method, mps)] = dict(status=s["status"], solver=s.get("solver"),
                                            runtime=pd.to_numeric(s.get("runtime"), errors="coerce"),
                                            total_delay=pd.to_numeric(s.get("total_delay"), errors="coerce"))
    rows = []
    for (ap, method, mps), paper in PAPER.items():
        r = found.get((ap, method, mps), dict(status="not run", solver=None, runtime=None, total_delay=None))
        rows.append(dict(airport=ap, method=method, mps=mps, paper=paper, **r))
    return pd.DataFrame(rows)


def validation():
    df = collect_validation_runs()
    df.to_excel(RESULTS / "validation" / "validation_collected.xlsx", index=False)
    lines = [r"\begin{tabular}{llcrrlrl}", r"\toprule",
             r"Airport & Method & $mps$ & Paper [s] & Ours [s] & Solver & Time [s] & Outcome\\", r"\midrule"]
    prev = None
    for r in df.itertuples(index=False):
        if prev is not None and r.airport != prev:
            lines.append(r"\midrule")
        prev = r.airport
        if r.status == "not run":
            verdict = r"\textit{pending (Gurobi run)}"
        elif r.method == "CADS-II":
            verdict = "synthetic UTXOT"
        elif abs(r.total_delay - r.paper) < 0.5:
            verdict = "match (calibrated)" if r.method == "FCFS" else "match"
        elif r.method == "FCFS" and r.airport == "ZUUU":
            verdict = "differs (plan unknown)"
        elif r.status == "time_limit":
            verdict = "time limit"
        else:
            verdict = "differs"
        solver = "" if r.method == "FCFS" or r.status == "not run" else str(r.solver)
        rt = "" if r.method == "FCFS" or r.status == "not run" else fmt(r.runtime, 1)
        mps = "" if r.method == "FCFS" else str(int(r.mps))
        name = "Single" if r.airport == "single" else r.airport
        lines.append(f"{name} & {r.method} & {mps} & {fmt(r.paper)} & "
                     f"{fmt(r.total_delay)} & {solver} & {rt} & {verdict}\\\\")
    lines += [r"\bottomrule", r"\end{tabular}"]
    (TAB / "validation.tex").write_text("\n".join(lines) + "\n")


SWEEP_LABEL = {"mps": "$mps$", "density": "ops/min", "dst": "$dst$ [s]", "sep_scale": "sep.\\ scale",
               "heavy": "Heavy share", "max_delay": "$Del$ [s]", "taxi_weight": "taxi weight $\\omega$",
               "n": "$N$"}


def sensitivity():
    rows = []
    for name in SWEEP_LABEL:
        p = RESULTS / "sensitivity" / f"{name}.xlsx"
        if not p.exists():
            continue
        df = pd.read_excel(p)
        opt_method = "CADS-II" if name == "taxi_weight" else "CADS"
        for v, g in df.groupby("value"):
            o = g[g.method == opt_method]
            f = g[g.method == "FCFS"]
            feas = o.status.isin(["optimal", "time_limit"])
            impr = None
            if len(f):
                m = o.merge(f, on="seed", suffixes=("", "_f"))
                m = m[m.total_delay_f > 0]
                if len(m):
                    impr = (100 * (m.total_delay_f - m.total_delay) / m.total_delay_f).mean()
            rows.append(dict(sweep=SWEEP_LABEL[name], value=v,
                             fcfs=f.total_delay.mean() if len(f) else None,
                             opt=o.total_delay[feas].mean() if feas.any() else None,
                             impr=impr, feas=f"{int(feas.sum())}/{len(o)}",
                             utxot=o.total_utxot_dep.mean() if name == "taxi_weight" else None,
                             rt=o.runtime.mean(), rtmax=o.runtime.max()))
    lines = [r"\begin{longtable}{llrrrcrr}", r"\toprule",
             r"Sweep & Value & FCFS [s] & CADS [s] & Impr.\ [\%] & Feasible & Mean time [s] & Max time [s]\\",
             r"\midrule", r"\endhead"]
    prev = None
    for r in rows:
        if prev is not None and r["sweep"] != prev:
            lines.append(r"\midrule")
        label = r["sweep"] if r["sweep"] != prev else ""
        prev = r["sweep"]
        v = r["value"]
        v = f"{v:g}" if isinstance(v, float) else str(v)
        lines.append(f"{label} & {v} & {fmt(r['fcfs'])} & {fmt(r['opt'])} & {fmt(r['impr'], 1)} & {r['feas']} & "
                     f"{fmt(r['rt'], 2)} & {fmt(r['rtmax'], 2)}\\\\")
    lines += [r"\bottomrule", r"\end{longtable}"]
    (TAB / "sensitivity.tex").write_text("\n".join(lines) + "\n")
    pd.DataFrame(rows).to_csv(TAB / "sensitivity_summary.csv", index=False)


def lp_excerpt():
    """First lines of a real LP file plus one constraint of each kind, long lines shortened."""
    p = RESULTS / "validation" / "instance5_single_CADS_mps2.lp"
    lines = p.read_text().splitlines()

    def short(s, n=110):
        return s if len(s) <= n else s[:n] + " ..."

    def take(k):  # line k, marked with "..." if the expression continues on the next line(s)
        cont = k + 1 < len(lines) and lines[k + 1].startswith("   ")
        s = lines[k]
        return short(s) if not cont else s[:110] + " ..."

    out, i = [], 0
    while i < len(lines) and not lines[i].startswith("Subject To"):
        if not lines[i].startswith("   "):
            out.append(take(i))
        i += 1
    out.append(lines[i])
    wanted = ["count_arr", "one_slot_A1:", "one_ac_p1:", "rwy_A1:", "earliest_p2:", "latest_p2:",
              "max_shift_A1:", "sep_AA_p", "sep_DA_p", "sep_AD_p", "sep_DD_p"]
    for w in wanted:
        for k, ln in enumerate(lines):
            if ln.strip().startswith(w):
                out.append(take(k))
                break
    out += ["...", "Bounds", next(ln for ln in lines if "<= t_p1 <=" in ln), "...", "Binaries",
            next(ln for k, ln in enumerate(lines) if k > 0 and lines[k - 1] == "Binaries"), "...", "End"]
    (TAB / "lp_excerpt.txt").write_text("\n".join(out) + "\n")


if __name__ == "__main__":
    lp_excerpt()
    model_size()
    print("model_size.tex")
    validation()
    print("validation.tex")
    sensitivity()
    print("sensitivity.tex")
