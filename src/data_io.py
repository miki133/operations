"""Instance data structures and Excel input/output.

An *instance* is everything the model needs: the flights, the runways, the
separation tables and the scalar parameters (max delay, mps, ...).

Excel layout of one instance file (data/instances/<name>.xlsx):
    sheet "flights": flight_id | op (A/D) | wake (S/M/L/H) | est_time | planned_runway
    sheet "runways": runway | allow_arr (1/0) | allow_dep (1/0)
    sheet "params" : key | value
    sheet "utxot"  : flight_id | runway | utxot          (optional, CADS-II only)

Separation tables live in data/separation.xlsx, one sheet per table, long format:
    lead_op | lead_wake | follow_op | follow_wake | sep_s
The instance parameter "separation_sheet" says which sheet to use.
"""
from __future__ import annotations

import re
from dataclasses import dataclass, field, replace
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"
INSTANCES = DATA / "instances"
RESULTS = ROOT / "results"
SEPARATION_FILE = DATA / "separation.xlsx"

WAKE_CLASSES = ("S", "M", "L", "H")
OPS = ("A", "D")
_NAME_OK = re.compile(r"^[A-Za-z][A-Za-z0-9_]*$")


@dataclass(frozen=True)
class Flight:
    id: str                     # e.g. "A1", "D3"  (used in variable names)
    op: str                     # "A" arrival or "D" departure
    wake: str                   # "S", "M", "L", "H"
    est: float                  # ETA (arrival) or ETD (departure) [s]
    planned_runway: str | None = None   # initial runway plan (FCFS + CADS-II)

    def __post_init__(self):
        if self.op not in OPS:
            raise ValueError(f"{self.id}: op must be A or D, got {self.op!r}")
        if self.wake not in WAKE_CLASSES:
            raise ValueError(f"{self.id}: wake must be one of {WAKE_CLASSES}, got {self.wake!r}")
        if not _NAME_OK.match(self.id):
            raise ValueError(f"flight id {self.id!r} must be alphanumeric (used in LP names)")


@dataclass
class Instance:
    name: str
    flights: list[Flight]
    runways: list[str]
    allow_arr: dict[str, bool]
    allow_dep: dict[str, bool]
    sep: dict[tuple[str, str, str, str], float]   # (lead_op, lead_wake, follow_op, follow_wake) -> d [s]
    dst: dict[tuple[str, str], float]             # (lead_op, follow_op) -> staggered sep between different runways [s]
    del_a: float = 500.0                          # max delay arrivals [s]
    del_d: float = 500.0                          # max delay departures [s]
    d_max: float | None = None                    # D_max; None -> max of the separation table
    mps: int = 2                                  # max position shift
    sep_scale: float = 1.0                        # multiplier on all wake separations (sensitivity)
    utxot: dict[tuple[str, str], float] = field(default_factory=dict)  # (flight, runway) -> unimpeded taxi-out [s]
    max_sobt: float = 0.0                         # MaxSOBT: off-block advance that can absorb extra taxi time [s]
    taxi_weight: float = 1.0                      # multiplier on the CADS-II taxi term (sensitivity)
    separation_sheet: str = ""                    # where the sep table came from (for reporting)

    # ---------------------------------------------------------------- helpers
    def __post_init__(self):
        for r in self.runways:
            if not _NAME_OK.match(r):
                raise ValueError(f"runway name {r!r} must be alphanumeric (used in LP names)")
        ids = [f.id for f in self.flights]
        if len(ids) != len(set(ids)):
            raise ValueError("duplicate flight ids")

    @property
    def arrivals(self) -> list[Flight]:
        return [f for f in self.flights if f.op == "A"]

    @property
    def departures(self) -> list[Flight]:
        return [f for f in self.flights if f.op == "D"]

    @property
    def n(self) -> int:
        return len(self.flights)

    def flight(self, fid: str) -> Flight:
        return next(f for f in self.flights if f.id == fid)

    def d(self, lead: Flight, follow: Flight) -> float:
        """Minimum wake separation, `follow` after `lead` on the SAME runway (d_{i,j}, i=follow, j=lead)."""
        return self.sep_scale * self.sep[(lead.op, lead.wake, follow.op, follow.wake)]

    def dst_val(self, lead: Flight, follow: Flight) -> float:
        """Minimum staggered separation, `follow` after `lead` on DIFFERENT (correlated) runways."""
        return self.dst.get((lead.op, follow.op), 0.0)

    @property
    def D_max(self) -> float:
        if self.d_max is not None:
            return self.d_max
        return self.sep_scale * max(self.sep.values())

    def max_delay(self, f: Flight) -> float:
        return self.del_a if f.op == "A" else self.del_d

    def allowed(self, f: Flight, r: str) -> bool:
        return self.allow_arr[r] if f.op == "A" else self.allow_dep[r]

    def fcfs_order(self) -> list[Flight]:
        """First-come-first-served order: by estimated time, ties broken by flight id."""
        return sorted(self.flights, key=lambda f: (f.est, f.id))

    def fcfs_position(self) -> dict[str, int]:
        return {f.id: k + 1 for k, f in enumerate(self.fcfs_order())}

    def slot_window(self, f: Flight) -> range:
        """Slots flight f may occupy under the max-position-shift rule (constraint 13)."""
        pos = self.fcfs_position()[f.id]
        return range(max(1, pos - self.mps), min(self.n, pos + self.mps) + 1)

    def taxi_cost(self, f: Flight, planned: str, new: str) -> float:
        """W: extra taxi-out time if departure f moves from its planned runway to `new` (Eq. 1, see notes)."""
        if not self.utxot:
            return 0.0
        w = self.utxot[(f.id, new)] - self.utxot[(f.id, planned)] - self.max_sobt
        return max(0.0, w)

    def with_(self, **changes) -> "Instance":
        """Copy with some fields changed, e.g. inst.with_(mps=4)."""
        return replace(self, **changes)


# ------------------------------------------------------------------ separation tables
def load_separation(sheet: str, path: Path = SEPARATION_FILE) -> dict[tuple[str, str, str, str], float]:
    df = pd.read_excel(path, sheet_name=sheet)
    sep = {}
    for row in df.itertuples(index=False):
        sep[(row.lead_op, row.lead_wake, row.follow_op, row.follow_wake)] = float(row.sep_s)
    missing = [(a, b, c, e) for a in OPS for b in WAKE_CLASSES for c in OPS for e in WAKE_CLASSES
               if (a, b, c, e) not in sep]
    if missing:
        raise ValueError(f"separation sheet {sheet!r} is missing {len(missing)} combinations, e.g. {missing[0]}")
    return sep


def separation_to_frame(sep: dict) -> pd.DataFrame:
    rows = [dict(lead_op=k[0], lead_wake=k[1], follow_op=k[2], follow_wake=k[3], sep_s=v) for k, v in sep.items()]
    return pd.DataFrame(rows)


# ------------------------------------------------------------------ instances
_PARAM_TYPES = dict(del_a=float, del_d=float, d_max=float, mps=int, sep_scale=float, max_sobt=float,
                    taxi_weight=float, dst_AA=float, dst_AD=float, dst_DA=float, dst_DD=float,
                    separation_sheet=str)


def load_instance(path: str | Path, sep_path: Path = SEPARATION_FILE) -> Instance:
    path = Path(path)
    if not path.is_absolute() and not path.exists():
        path = INSTANCES / path
    if path.suffix == "":
        path = path.with_suffix(".xlsx")
    sheets = pd.read_excel(path, sheet_name=None)

    fl = sheets["flights"]
    flights = []
    for row in fl.itertuples(index=False):
        pr = getattr(row, "planned_runway", None)
        pr = None if (pr is None or (isinstance(pr, float) and pd.isna(pr))) else str(pr)
        flights.append(Flight(str(row.flight_id), str(row.op), str(row.wake), float(row.est_time), pr))

    rw = sheets["runways"]
    runways = [str(r) for r in rw["runway"]]
    allow_arr = {str(r): bool(a) for r, a in zip(rw["runway"], rw["allow_arr"])}
    allow_dep = {str(r): bool(a) for r, a in zip(rw["runway"], rw["allow_dep"])}

    params = {}
    for row in sheets["params"].itertuples(index=False):
        key = str(row.key)
        if key not in _PARAM_TYPES:
            raise ValueError(f"unknown parameter {key!r} in {path.name}")
        if pd.isna(row.value):
            continue
        params[key] = _PARAM_TYPES[key](row.value)

    sheet = params.pop("separation_sheet", "table1_published")
    dst = {(a, b): params.pop(f"dst_{a}{b}", 0.0) for a in OPS for b in OPS}

    utxot = {}
    if "utxot" in sheets:
        for row in sheets["utxot"].itertuples(index=False):
            utxot[(str(row.flight_id), str(row.runway))] = float(row.utxot)

    return Instance(name=path.stem, flights=flights, runways=runways, allow_arr=allow_arr,
                    allow_dep=allow_dep, sep=load_separation(sheet, sep_path), dst=dst, utxot=utxot,
                    separation_sheet=sheet, **params)


def save_instance(inst: Instance, path: str | Path) -> Path:
    path = Path(path)
    if not path.is_absolute():
        path = INSTANCES / path
    path = path.with_suffix(".xlsx")
    path.parent.mkdir(parents=True, exist_ok=True)

    flights = pd.DataFrame([dict(flight_id=f.id, op=f.op, wake=f.wake, est_time=f.est,
                                 planned_runway=f.planned_runway) for f in inst.flights])
    runways = pd.DataFrame([dict(runway=r, allow_arr=int(inst.allow_arr[r]), allow_dep=int(inst.allow_dep[r]))
                            for r in inst.runways])
    params = dict(separation_sheet=inst.separation_sheet or "table1_published", del_a=inst.del_a,
                  del_d=inst.del_d, d_max=inst.d_max, mps=inst.mps, sep_scale=inst.sep_scale,
                  max_sobt=inst.max_sobt, taxi_weight=inst.taxi_weight,
                  **{f"dst_{a}{b}": inst.dst.get((a, b), 0.0) for a in OPS for b in OPS})
    params = pd.DataFrame([dict(key=k, value=v) for k, v in params.items()])

    with pd.ExcelWriter(path) as xw:
        flights.to_excel(xw, sheet_name="flights", index=False)
        runways.to_excel(xw, sheet_name="runways", index=False)
        params.to_excel(xw, sheet_name="params", index=False)
        if inst.utxot:
            ut = pd.DataFrame([dict(flight_id=k[0], runway=k[1], utxot=v) for k, v in inst.utxot.items()])
            ut.to_excel(xw, sheet_name="utxot", index=False)
    return path
