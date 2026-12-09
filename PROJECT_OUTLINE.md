# Project Outline: Reproducing CADS (Flexible Combined Arrival–Departure Scheduling)

**Course:** Operations Optimisation, group assignment
**Source paper:** Xia, Hu, Yan, Wen, Hou, *"Flexible Combined Arrival–Departure Aircraft Scheduling"*,
Journal of Aerospace Information Systems 23(2), 2026, pp. 100–118. doi:10.2514/1.I011688
**Type:** runway scheduling (on the pre-approved list, so no appointment needed)

---

## 1. Scope

What we reproduce:
- **CADS:** MILP that minimises total runway delay (Eq. 2, constraints 4–17)
- **CADS-II:** the same model plus a runway-change / taxi-out cost term (Eq. 3)
- **Three runway operation modes**, each obtained by changing parameters only:

  | Mode | Setting |
  |---|---|
  | Single runway | `R = 1` |
  | Independent parallel runways | `R ≥ 2`, `dst = 0` |
  | Correlated (closely spaced) runways | `R ≥ 2`, `dst > 0` (paper uses 58 s at ZUUU) |

- **Baseline:** first-come-first-served (FCFS) scheduler, used for comparison as the paper does

Out of scope: the paper's rolling-horizon "boundary aircraft" decomposition, real UTXOT data (not published numerically).

---

## 2. Mathematical model (as we will implement it)

### Sets
| Symbol | Meaning |
|---|---|
| `F = Fa ∪ Fd` | aircraft (arrivals, departures) |
| `P = {1..Na+Nd}` | position slots in the combined sequence |
| `R = Ra ∪ Rd` | runways (available for arrival / departure) |

### Parameters
| Symbol | Meaning |
|---|---|
| `Eta_f`, `Etd_f` | estimated time of arrival / departure |
| `Del_a`, `Del_d` | maximum delay arrival / departure (paper: 500 s) |
| `d_ij` | min. wake separation, `i` following `j`, same runway (Table 1, by S/M/L/H class and A/D type) |
| `dst_ij` | min. staggered separation, correlated runways |
| `D_max` | max. wake separation of any pair (paper: 172 s) |
| `mps` | max. position shift from the FCFS order (2, 3, 4) |
| `IntΨd_{f,r}` | initial (planned) departure runway (CADS-II) |
| `W_{i,f,r}`, `α_i` | taxi-out cost of moving departure `f` from runway `r` to `i`, and its weight (CADS-II) |

### Decision variables
| Variable | Type | Meaning |
|---|---|---|
| `ya[f,p]`, `yd[f,p]` | binary | arrival / departure `f` occupies slot `p` |
| `Ψa[f,r]`, `Ψd[f,r]` | binary | arrival / departure `f` uses runway `r` |
| `t[p]` | continuous ≥ 0 | scheduled time of slot `p` |

### Objective
- **CADS (Eq. 2):** `min Σ_p ( t_p − Σ_f ( ya[f,p]·Eta_f + yd[f,p]·Etd_f ) )`
- **CADS-II (Eq. 3):** Eq. 2 `− Σ_{fd} Σ_r Ψd[fd,r] · IntΨd[fd,r] · Σ_i α_i W_{i,fd,r}`

### Constraints (named in code exactly like this)
| Eq. | Name in code | Function |
|---|---|---|
| 4, 5 | `count_arr`, `count_dep` | all arrivals / departures are scheduled |
| 6 | `one_slot_per_ac[f]` | each aircraft gets exactly one slot |
| 7 | `one_ac_per_slot[p]` | each slot holds exactly one aircraft |
| 8, 9 | `runway_arr[f]`, `runway_dep[f]` | each scheduled aircraft gets exactly one runway |
| 10 | `closed_rwy[r]` | optional: forbid arrivals or departures on a runway (mode setting) |
| 11 | `earliest[p]` | slot time ≥ ETA/ETD of the aircraft in it |
| 12 | `latest[p]` | slot time ≤ ETA/ETD + max delay |
| 13 | `max_shift[f]` | aircraft stays within ±mps of its FCFS position |
| 14–17 | `sep_AA`, `sep_AD`, `sep_DD`, `sep_DA` `[p,μ,r,r',i,j]` | wake and staggered separation for all four A/D pair types |

### Interpretation decisions (to document in the report)
The paper's notation has a few problems that we must resolve and justify:
1. **Eq. 2:** `(ya+yd)(Eta+Etd)` is implemented as `ya·Eta + yd·Etd`, since an arrival has no ETD.
2. **Eqs. 14–17:** the slot indicator uses `p−1`, but the time uses `t_{p−μ}`, `μ ∈ [1,p]`.
   - Decide whether the indicator should read `p−μ`.
   - Test both readings in verification.
3. **`D_max = 172` is a second flaw in the paper.** Table 1 contains 174 s (Heavy→Small arrival). When those two
   aircraft use *different* runways, the constraint only relaxes to `2·174 − 2·172 = 4 s` instead of ≤ 0.
   - V12b reproduces the spurious 4 s delay; V12a shows that `D_max = max d_ij = 174` gives the correct 0 s.
   - Use 172 only to reproduce the paper's numbers (instance files).
   - Everywhere else use `max d_ij`: the generator and verification already do.
4. **Eq. 13:** the index range is garbled. Implement as `Σ_{ρ = pos_f − mps}^{pos_f + mps} (ya[f,ρ] + yd[f,ρ]) = 1`, clipped to `[1, N]`.
5. **Fig. 7** is a duplicate of Fig. 5, so the ZUUU timeline figure is not available for validation.
6. **Eq. 1 (taxi cost):** as printed, `W = UTXOT_r − UTXOT_i − MaxSOBT` would reward staying on a *far*
   runway. We implement `W = max(0, UTXOT_new − UTXOT_planned − MaxSOBT)`, the extra taxi time of switching.
   `α_i` is equal over the other departure runways.
7. **Table 1 ≠ the values used in the figures.** Back-calculating from the Fig. 5 and Fig. 8 timelines:
   - arrival→departure is **70 s** (Table 1 says 60)
   - departure→Heavy arrival is **90 s** (Table 1 says 99)

   With these values our FCFS and CADS reproduce Fig. 5 exactly. Both variants are in `data/separation.xlsx`.
8. **ZPPP runway plan:** the departure runways in Fig. 6 are hard to read. We searched all 2¹² plans; exactly
   one (and its mirror image) reproduces the Fig. 6 FCFS timeline (547 s).

### Implementation status (9 Dec 2026)
- Done: data files, model, LP writer, Gurobi/HiGHS solving, FCFS, checker, plots, all experiment scripts.
- Verification: **20/20 cases pass**. Two of them demonstrate flaws in the paper:
  - V8b and V13b: the literal `p−1` reading breaks separation.
  - V12b: `D_max = 172` adds a spurious 4 s delay.
- **Calibration vs. validation (say this explicitly in the report):** some inputs were *fitted* so that the
  FCFS numbers match. The FCFS matches are therefore calibration, not evidence. The fitted inputs are:
  - the as-used separation table (decision 7)
  - the ZPPP runway plan (decision 8)
  - the ZUUU departures-only staggered separation (decision 9)

  The real validation is that **CADS then matches the published optima without any further tuning**: 2931/2891/2804, 441 and 55 s.
  ZUUU is weaker evidence: its flight data and `dst` rule are assumptions, so call it "consistent with the paper", not "validated".
- Validation:

  | Case | Result |
  |---|---|
  | Single runway, FCFS | 3471 s, matches |
  | Single runway, CADS, `mps` 2/3/4 | 2931/2891/2804 s, all match |
  | ZPPP, FCFS / CADS | 547 / 441 s, both match |
  | ZUTF, FCFS / CADS (`mps` 2) | 335 / 55 s, both match |
  | ZUUU, CADS, `mps` 2/3/4 | 825/764/764 s, all match (with assumptions 9) |
  | ZUUU, FCFS | 825 s vs paper 2236 s (the paper's FCFS runway plan for ZUUU is unknown) |
  | ZPPP / ZUTF, CADS-II | 520 / 55 s vs paper 472 / 85 s (we use synthetic UTXOT) |
  | Not yet run | ZPPP and ZUTF at `mps` 3/4; wait for the Gurobi academic licence (HiGHS is slow) |
- Sensitivity: scripts for all 8 sweeps are ready, but only a smoke test has run (the `mps` sweep, N = 8, one seed).
  After the academic licence, run every sweep with 3–5 seeds and report the mean and spread.

9. **ZUUU assumptions:**
   - The 58 s staggered separation applies **only between departures**. Fig. 10a shows arrival/departure pairs on the two runways closer than 58 s.
   - The flight data is the same as Fig. 5. The paper doesn't print ZUUU's data, because Fig. 7 duplicates Fig. 5.
   - With both assumptions, every CADS value matches the paper.

---

## 3. Implementation plan

**Stack:** Python + Gurobi (`gurobipy`) · pandas/openpyxl for Excel I/O · matplotlib for plots.

**Licence:** constraints 14–17 grow as roughly `N³ · R²`, so 15 aircraft gives tens of thousands of rows. The free size-limited pip licence (2000 vars/constraints) is not enough; get the **academic licence**.

**Python:** check that `gurobipy` has a wheel for Python 3.14. If not, use a 3.12/3.13 venv.

```
operations/
├── PROJECT_OUTLINE.md
├── README.md                       # setup + how to run
├── requirements.txt
├── data/
│   ├── separation.xlsx             # Table 1 wake separations (published + as-used variant)
│   └── instances/                  # one .xlsx per instance: flights, runways, params, utxot (synthetic)
├── src/
│   ├── data_io.py                  # Instance/Flight classes, Excel read/write
│   ├── model.py                    # CADS / CADS-II MILP with named vars & constraints
│   ├── lpmodel.py                  # writes .lp file, solves with Gurobi (or HiGHS fallback)
│   ├── fcfs.py                     # FCFS baseline scheduler
│   ├── checks.py                   # independent feasibility checker (separation, windows, shifts)
│   ├── runner.py                   # run method on instance -> metrics, .lp, .xlsx
│   ├── generator.py                # random instances for sensitivity analysis
│   └── plots.py                    # timeline plots (like Figs. 5–8) + sensitivity graphs
├── experiments/
│   ├── make_input_data.py          # builds data/ from the paper's numbers
│   ├── verification.py
│   ├── validation.py
│   └── sensitivity.py
├── results/                        # .lp files, Excel output, figures
└── report/
```

**Key design point:** `checks.py` checks every output schedule independently of the MILP, recomputing every pairwise separation from the result. This is our main verification tool.

---

## 4. Verification (small cases with a known answer)

Each test case targets one constraint and has an answer we can work out by hand.

| # | Test case | Expected result |
|---|---|---|
| V1 | 2 arrivals, same runway, ETAs far apart | 0 delay, both at their ETA |
| V2 | Heavy + Small arrival, same ETA, 1 runway | FCFS (Heavy first) = 174 s; optimum swaps them → 69 s (Table 1) |
| V3 | Same as V2 but 2 independent runways (`dst = 0`) | 0 delay, one per runway |
| V4 | Same as V3 but correlated runways (`dst = 58`) | delay = 58 s |
| V5 | Arrival-only runway closed via Eq. 10 | no arrival is ever assigned to it |
| V6 | `mps = 0` | solution equals FCFS order |
| V7 | ETAs packed so delay must exceed `Del` | model reports **infeasible** |
| V8a/b | H, S arrivals on R1 with a departure on R2 between them | 69 s with the `p−μ` reading; the `p−1` reading lets them land 0 s apart (checker flags it) |
| V9 | CADS-II with very high taxi cost | no departure changes runway |
| V10 | CADS-II with zero taxi cost | same objective as CADS |
| V11 | Small arrival then Medium departure | 60 s (arrival→departure separation) |
| V12a/b | H then S arrival on 2 independent runways, `mps = 0` | 0 s with `D_max = 174`; spurious 4 s with the paper's 172 |
| V13a/b | H arr → M dep → S arr, 1 runway (Table 1 breaks the triangle inequality: 60 + 112 < 174) | 231 s with μ look-back; `p−1` gives 229 s and violates H→S |
| V14a/b/c | 3 runways: independent / correlated (`dst = 30`) / ZUTF-style closures | 0 / 90 / 0 s |
| V15 | CADS-II with MaxSOBT = 250 (W = 50 < 60 s delay) | one departure switches runway, 0 s |

Status: implemented in `experiments/verification.py`; all 20 pass.

Every case should also pass `checks.py`, and we inspect its `.lp` file by hand at least once.

---

## 5. Validation (optional, but planned)

The paper publishes full data for **instance 5** (6 arrivals + 6 departures, Figs. 5, 6, 8) and Table 1.

| Target from the paper | Value |
|---|---|
| Single runway, FCFS | 3471 s |
| Single runway, CADS, `mps = 2` | 2931 s |
| Single runway, CADS, `mps = 4` | 2804 s |
| ZPPP, independent runways: FCFS / CADS | 547 / 441 s |
| ZPPP, independent runways: CADS-II | 472 s |
| ZUTF, three runways: FCFS / CADS / CADS-II | 335 / 55 / 85 s |

Rules for comparing:
- Our CADS objective must never be **lower** than the paper's optimum. If it is, we have a bug, or there is an interpretation difference that we must explain.
- CADS-II cannot be matched exactly because UTXOT is not published. We only compare qualitatively (more delay but less taxi time than CADS).

---

## 6. Sensitivity analysis (large scenario)

**Base case:** ~15–20 aircraft generated in the style of Table 2 (mixed S/M/L/H, about 1 operation per minute).

| Parameter swept | Range | Output to plot |
|---|---|---|
| `mps` | 0 → 6 | total delay, max delay, solve time |
| Traffic density (operations/min) | 0.5 → 2.5 | total delay CADS vs FCFS, % improvement |
| Staggered separation `dst` | 0 → 120 s | total delay (shows independent → correlated → single-like) |
| Separation scaling (× Table 1) | 0.8 → 1.5 | total delay, runway balance |
| Fleet mix (% Heavy) | 0 → 50% | total delay |
| Max delay `Del` | 100 → 900 s | feasibility boundary, delay |
| CADS-II weights `α` / taxi cost scale | 0 → large | trade-off curve: runway delay vs total taxi-out time (Pareto-style) |
| Number of aircraft N | 6 → 25 | solve time (scalability limit) |

**Presentation:** line plots with FCFS as the reference line, a delay-vs-taxi trade-off curve for CADS-II, a solve-time-vs-N curve (log scale), and timeline plots for selected cases.

---

## 7. Report structure (grading criteria in brackets)

1. Introduction: runway scheduling, operation modes, why combined A/D scheduling matters
2. Model description [model description, complexity]: sets, parameters, variables, objective, constraints in our own words, interpretation decisions
3. Implementation: tools, data flow (Excel → Gurobi → Excel/plots), naming, `.lp` export
4. Verification [verification scenarios]: V1–V10 with expected vs obtained results
5. Validation: instance 5 vs the paper's tables and figures
6. Sensitivity analysis [sensitivity analysis]: graphs and interpretation
7. Conclusions [conclusions]: usability (fast for ≤15 aircraft, mode-flexible) and limitations:
   - static ETAs
   - no load balancing or priority flights
   - poor scaling with N and `mps`
   - notation ambiguities
   - synthetic UTXOT
8. References, appendix (code listing / `.lp` excerpt)

---

## 8. Work order / task split

| Step | Task | Depends on |
|---|---|---|
| 1 | Install Gurobi academic licence, set up Python env | — |
| 2 | Encode Table 1 + instance 5 data in Excel | — |
| 3 | `data_io.py`, `fcfs.py`, `checks.py` | 2 |
| 4 | `model.py` (CADS), single runway first | 1, 3 |
| 5 | Verification V1–V8, fix interpretation issues | 4 |
| 6 | Extend to multi-runway + CADS-II, V9–V10 | 5 |
| 7 | Validation on instance 5 | 6 |
| 8 | Instance generator + sensitivity runs + plots | 6 |
| 9 | Report writing (can start sections 1–2 in parallel with step 3) | — |

**Can run in parallel:** steps 2, 3 and 9 (sections 1–2 of the report) can be split across group members.
