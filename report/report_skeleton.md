# Report skeleton: Reproducing CADS (Xia et al., 2026)

This is a working skeleton, not the final report. Each section lists what goes in and where the
material lives in the repo. Grading criteria are shown in brackets.

## 1. Introduction
- Runway scheduling; single / independent / correlated runway operation modes
- Why combined arrival–departure scheduling; the paper's contribution: one MILP for all modes
- Our aim: reproduce, verify, validate, and test the sensitivity of CADS / CADS-II

## 2. Model description [model description, complexity]
- Sets, parameters, variables, objectives (2) and (3), constraints (4)–(17) in our own words
  (source: `PROJECT_OUTLINE.md` §2, `src/model.py` docstring)
- How the operation mode follows from the parameters (`R = 1`; `dst = 0`; `dst > 0`)
- Interpretation decisions 1–9 and why each was needed

## 3. Implementation
- Python, LP-file writer, Gurobi (HiGHS fallback), Excel input/output, naming scheme, `.lp` export
- Model size: number of variables and constraints vs N, mps and number of runways (from the `n_vars`/`n_cons` columns)

## 4. Verification [verification scenarios]
- Table of V1–V15: purpose, expected value worked out by hand, obtained value
  (source: `results/verification/verification_summary.xlsx`, timelines `V*_timeline.png`)
- The independent checker (`src/checks.py`) and why it matters
- **Two flaws in the paper, each shown by a test:**
  1. The `p−1` indicator only separates adjacent slots: V8b (0 s gap on one runway) and V13b (triangle inequality)
  2. `D_max = 172 < max d_ij = 174`: V12b (spurious 4 s delay)

## 5. Validation
- **Calibration** (state this honestly). These inputs were fitted so that FCFS matches:
  - the as-used separation table (A→D 70 s, D→H-arrival 90 s)
  - the ZPPP runway plan (search over all 2¹² plans)
  - the ZUUU departures-only staggered separation
- **Validation:** with those inputs fixed, CADS reproduces the published optima with no further tuning
  - single runway: 2931 / 2891 / 2804 s
  - ZPPP: 441 s
  - ZUTF: 55 s
- ZUUU: consistent with the paper (825 / 764 / 764 s), but its data are assumptions, so it is weaker evidence
- CADS-II: compare qualitatively only, because the taxi times are synthetic
  (source: `results/validation/validation_summary.xlsx`, `*_timeline.png`)

## 6. Sensitivity analysis [sensitivity analysis]
- One subsection per sweep. Each gets a plot of the mean ± spread over seeds and 2–3 sentences of interpretation:
  - `mps`
  - traffic density
  - `dst` (independent → correlated)
  - separation scale
  - Heavy share
  - max delay (feasibility)
  - CADS-II taxi weight (trade-off curve)
  - N (solve time)
- Source: `results/sensitivity/*.xlsx`, `*.png`

## 7. Conclusions [conclusions]
- **Usability:**
  - exact optimum, and the same model covers all runway modes
  - fast for small N with Gurobi
  - the `.lp` files are transparent
- **Limitations:**
  - the model is static (all ETAs/ETDs known in advance)
  - no load balancing and no priority flights
  - solve time grows quickly with N and `mps`
  - the slot formulation has weak big-M constraints
  - the paper has notation errors and two real flaws
  - the CADS-II taxi times are synthetic
- Recommendations: fix the indicator (`p−μ`) and set `D_max = max d_ij`

## Appendix
- Excerpt of an `.lp` file, full verification table, code structure
