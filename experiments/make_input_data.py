"""Create the input Excel files in data/ from the numbers published in the paper.

    python -m experiments.make_input_data

Writes
  data/separation.xlsx                  Table 1 (two variants, see below)
  data/instances/instance5_single.xlsx  Fig. 5  (single runway)
  data/instances/instance5_ZPPP.xlsx    Fig. 6  (two independent runways)
  data/instances/instance5_ZUTF.xlsx    Fig. 8  (three runways: dep-only, arr-only, mixed)
  data/instances/instance5_ZUUU.xlsx    ZUUU (correlated runways, dst = 58 s); flight data assumed = Fig. 5

Separation variants
  table1_published    : Table 1 exactly as printed.
  as_used_in_figures  : back-calculated from the FCFS/CADS timelines in Figs. 5 and 8:
                        arrival -> departure = 70 s (Table 1 says 60) and
                        departure -> Heavy arrival = 90 s (Table 1 says 99).
                        With these values the FCFS timeline of Fig. 5 is reproduced exactly (3471 s).
"""
from __future__ import annotations

import sys
from pathlib import Path

import numpy as np
import pandas as pd

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from src.data_io import (DATA, OPS, SEPARATION_FILE, WAKE_CLASSES, Flight, Instance,  # noqa: E402
                         save_instance, separation_to_frame)

W = WAKE_CLASSES  # S, M, L, H

# ---------------------------------------------------------------- Table 1 (rows = leading, columns = following)
TABLE1 = {
    ("A", "A"): [[87, 76, 76, 69],
                 [145, 101, 76, 69],
                 [145, 101, 101, 103],
                 [174, 127, 127, 103]],
    ("D", "A"): [[112, 99, 99, 99]] * 4,
    ("D", "D"): [[60, 60, 60, 60]] * 4,
    ("A", "D"): [[60, 60, 60, 60]] * 4,
}


def table_to_dict(tab) -> dict:
    sep = {}
    for (lo, fo), mat in tab.items():
        for i, lw in enumerate(W):
            for j, fw in enumerate(W):
                sep[(lo, lw, fo, fw)] = float(mat[i][j])
    return sep


def make_separation_file():
    published = table_to_dict(TABLE1)
    used = dict(published)
    for lw in W:
        used[("D", lw, "A", "H")] = 90.0
        for fw in W:
            used[("A", lw, "D", fw)] = 70.0
    with pd.ExcelWriter(SEPARATION_FILE) as xw:
        separation_to_frame(published).to_excel(xw, sheet_name="table1_published", index=False)
        separation_to_frame(used).to_excel(xw, sheet_name="as_used_in_figures", index=False)
        pd.DataFrame({"note": [
            "Long format: separation (s) required when 'follow' operates after 'lead'.",
            "op: A = arrival, D = departure; wake: S/M/L/H.",
            "table1_published = Table 1 of Xia et al. (2026) as printed.",
            "as_used_in_figures = values back-calculated from Figs. 5 and 8 (A->D 70 s, D->H-arrival 90 s).",
        ]}).to_excel(xw, sheet_name="README", index=False)
    return published, used


# ---------------------------------------------------------------- instance 5 (6 arrivals + 6 departures)
# Fig. 5 (single runway)
SINGLE = [("A1", "A", "L", 300), ("A2", "A", "M", 350), ("A3", "A", "S", 400),
          ("A4", "A", "H", 480), ("A5", "A", "M", 530), ("A6", "A", "H", 600),
          ("D1", "D", "M", 240), ("D2", "D", "M", 330), ("D3", "D", "S", 380),
          ("D4", "D", "M", 460), ("D5", "D", "M", 500), ("D6", "D", "M", 540)]

# Figs. 6 and 8 (ZPPP and ZUTF) use slightly different times: A1 = 280, D6 = 580
MULTI = [(i, o, w, {"A1": 280, "D6": 580}.get(i, t)) for i, o, w, t in SINGLE]

# Planned runways. Arrivals read from Figs. 6 / 8. The ZPPP departures were found by searching all 2^12
# runway plans for the one whose FCFS schedule reproduces the FCFS panel of Fig. 6 exactly (547 s);
# the ZUTF plan reproduces the FCFS panel of Fig. 8 exactly (335 s).
ZPPP_PLAN = {"A1": "R03", "A3": "R03", "A5": "R03", "D2": "R03", "D4": "R03", "D5": "R03",
             "A2": "R04", "A4": "R04", "A6": "R04", "D1": "R04", "D3": "R04", "D6": "R04"}
ZUTF_PLAN = {"A1": "R02", "A2": "R02", "A5": "R02", "A6": "R02",
             "A3": "R01", "A4": "R01", "D1": "R01", "D3": "R01", "D5": "R01",
             "D2": "R11", "D4": "R11", "D6": "R11"}


def flights(data, plan=None, default=None):
    return [Flight(i, o, w, float(t), (plan or {}).get(i, default)) for i, o, w, t in data]


def synthetic_utxot(fls, runways, allow_dep, seed):
    """UTXOT is only published as scatter plots, so we draw plausible values (400-1200 s) per departure/runway."""
    rng = np.random.default_rng(seed)
    return {(f.id, r): float(rng.integers(40, 121) * 10)
            for f in fls if f.op == "D" for r in runways if allow_dep[r]}


def main():
    published, _ = make_separation_file()
    common = dict(sep=published, separation_sheet="as_used_in_figures", del_a=500, del_d=500, d_max=172, mps=2)
    nodst = {(a, b): 0.0 for a in OPS for b in OPS}

    # single runway
    inst = Instance(name="instance5_single", flights=flights(SINGLE, default="R1"), runways=["R1"],
                    allow_arr={"R1": True}, allow_dep={"R1": True}, dst=nodst, **common)
    print("wrote", save_instance(inst, "instance5_single"))

    # ZPPP: two independent parallel runways, both mixed
    rw = ["R03", "R04"]
    aa, ad = {r: True for r in rw}, {r: True for r in rw}
    fl = flights(MULTI, ZPPP_PLAN)
    inst = Instance(name="instance5_ZPPP", flights=fl, runways=rw, allow_arr=aa, allow_dep=ad, dst=nodst,
                    utxot=synthetic_utxot(fl, rw, ad, seed=1), **common)
    print("wrote", save_instance(inst, "instance5_ZPPP"))

    # ZUTF: R11 departures only, R02 arrivals only, R01 mixed; independent
    rw = ["R11", "R02", "R01"]
    aa = {"R11": False, "R02": True, "R01": True}
    ad = {"R11": True, "R02": False, "R01": True}
    fl = flights(MULTI, ZUTF_PLAN)
    inst = Instance(name="instance5_ZUTF", flights=fl, runways=rw, allow_arr=aa, allow_dep=ad, dst=nodst,
                    utxot=synthetic_utxot(fl, rw, ad, seed=2), **common)
    print("wrote", save_instance(inst, "instance5_ZUTF"))

    # ZUUU: R02R mixed, R02L departures only; correlated runways, staggered separation 58 s between
    # DEPARTURES only (Fig. 10a shows arrival/departure pairs on different runways closer than 58 s).
    # With the Fig. 5 flight data this reproduces the published CADS optimum (825 s at mps = 2).
    rw = ["R02R", "R02L"]
    aa = {"R02R": True, "R02L": False}
    ad = {"R02R": True, "R02L": True}
    plan = {i: ("R02R" if o == "A" else "R02L") for i, o, _, _ in SINGLE}
    fl = flights(SINGLE, plan)
    inst = Instance(name="instance5_ZUUU", flights=fl, runways=rw, allow_arr=aa, allow_dep=ad,
                    dst={(a, b): (58.0 if (a, b) == ("D", "D") else 0.0) for a in OPS for b in OPS},
                    utxot=synthetic_utxot(fl, rw, ad, seed=3), **common)
    print("wrote", save_instance(inst, "instance5_ZUUU"))
    print("wrote", SEPARATION_FILE)


if __name__ == "__main__":
    main()
