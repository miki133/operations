# CADS reproduction: Operations Optimisation assignment

Reproduction of the combined arrival–departure scheduler (CADS / CADS-II) of
Xia et al., *Flexible Combined Arrival–Departure Aircraft Scheduling*, JAIS 23(2), 2026.
See [PROJECT_OUTLINE.md](PROJECT_OUTLINE.md) for the plan and the modelling decisions.

## Setup (Windows, PowerShell)

```powershell
py -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
```

Solvers:
- **Gurobi** (`gurobipy`): the pip licence is size-limited (2000 vars/constraints). Get the free
  academic licence (gurobi.com → Academic → Named-user licence, run `grbgetkey <key>`).
- **HiGHS** (`highspy`): open source, no limit, but much slower on these models. Used automatically
  when Gurobi refuses a model (`solver="auto"`).

## Run (from this folder)

```powershell
.venv\Scripts\python -m experiments.make_input_data      # (re)build data/*.xlsx from the paper
.venv\Scripts\python -m experiments.verification         # 12 hand-checked test cases
.venv\Scripts\python -m experiments.validation --quick   # instance 5 vs paper, mps=2
.venv\Scripts\python -m experiments.sensitivity --list   # available sweeps
.venv\Scripts\python -m experiments.sensitivity mps density --n 10 --seeds 0 1 2
```

## Layout

| Path | Contents |
|---|---|
| `data/separation.xlsx` | Table 1 wake separations (as published + as used in the paper's figures) |
| `data/instances/*.xlsx` | Instances: sheets `flights`, `runways`, `params`, `utxot` (editable in Excel) |
| `src/data_io.py` | `Instance`/`Flight` classes, Excel read/write |
| `src/model.py` | CADS / CADS-II MILP, Eqs. 2–17, with named variables and constraints |
| `src/lpmodel.py` | Writes the model to an `.lp` file, solves it with Gurobi or HiGHS |
| `src/fcfs.py` | First-come-first-served baseline |
| `src/checks.py` | Independent schedule checker (separation, windows, shifts, closures) |
| `src/runner.py` | Runs one method on one instance, computes metrics, saves `.lp` + `.xlsx` |
| `src/plots.py` | Timeline plots (like Figs. 5–8) and sensitivity plots |
| `src/generator.py` | Random instance generator for the sensitivity analysis |
| `experiments/` | `make_input_data`, `verification`, `validation`, `sensitivity` scripts |
| `results/` | All outputs (`.lp` files, schedules in Excel, figures, summary tables) |
| `report/` | The written report |

Each run writes `<instance>_<method>_mps<k>.lp` (open it to see every named constraint) and a
matching `.xlsx` with sheets `summary`, `schedule` and `violations`.
