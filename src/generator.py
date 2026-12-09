"""Random instance generator for the sensitivity analysis (style of Table 2 of the paper)."""
from __future__ import annotations

import numpy as np

from .data_io import OPS, WAKE_CLASSES, Flight, Instance, load_separation

# Runway layouts used in the paper (allow_arr, allow_dep)
LAYOUTS = {
    "single": {"R1": (True, True)},
    "ZPPP": {"R03": (True, True), "R04": (True, True)},          # independent, both mixed
    "ZUUU": {"R02R": (True, True), "R02L": (False, True)},       # correlated
    "ZUTF": {"R11": (False, True), "R02": (True, False), "R01": (True, True)},
}


def generate(n: int = 12, ops_per_min: float = 1.0, share_arr: float = 0.5,
             wake_mix: dict[str, float] | None = None, layout: str = "single", dst: float = 0.0,
             start: float = 240.0, seed: int = 0, sep_sheet: str = "table1_published",
             utxot_range: tuple[int, int] = (400, 1200), **params) -> Instance:
    """n flights with exponential inter-arrival times (mean 60/ops_per_min s), rounded to 10 s.

    wake_mix: probabilities for S/M/L/H (default ~ Table 2 averages: 18/58/11/13 %).
    dst: staggered separation applied to all op pairs on different runways (0 = independent).
    Remaining keyword arguments (mps, del_a, ...) are passed to Instance.
    """
    rng = np.random.default_rng(seed)
    wake_mix = wake_mix or {"S": 0.18, "M": 0.58, "L": 0.11, "H": 0.13}
    probs = np.array([wake_mix.get(w, 0.0) for w in WAKE_CLASSES])
    probs = probs / probs.sum()

    runways = list(LAYOUTS[layout])
    allow_arr = {r: LAYOUTS[layout][r][0] for r in runways}
    allow_dep = {r: LAYOUTS[layout][r][1] for r in runways}

    gaps = rng.exponential(60.0 / ops_per_min, size=n)
    times = start + np.round(np.cumsum(gaps) - gaps[0], -1)
    n_arr = int(round(share_arr * n))
    ops = np.array(["A"] * n_arr + ["D"] * (n - n_arr))
    rng.shuffle(ops)

    flights, ka, kd = [], 0, 0
    for t, op in zip(times, ops):
        if op == "A":
            ka += 1
            fid = f"A{ka}"
        else:
            kd += 1
            fid = f"D{kd}"
        allowed = [r for r in runways if (allow_arr if op == "A" else allow_dep)[r]]
        flights.append(Flight(fid, str(op), str(rng.choice(WAKE_CLASSES, p=probs)), float(t),
                              str(rng.choice(allowed))))

    utxot = {(f.id, r): float(rng.integers(utxot_range[0] // 10, utxot_range[1] // 10 + 1) * 10)
             for f in flights if f.op == "D" for r in runways if allow_dep[r]}
    return Instance(name=f"gen_{layout}_n{n}_s{seed}", flights=flights, runways=runways, allow_arr=allow_arr,
                    allow_dep=allow_dep, sep=load_separation(sep_sheet), separation_sheet=sep_sheet,
                    dst={(a, b): dst for a in OPS for b in OPS}, utxot=utxot, **params)
