# METU Policy Making on Corona Virus Spread

An **agent-based, stochastic simulation** (MATLAB) that models how a virus spreads through a
population and quantifies the effectiveness of different government intervention policies.
Built as a term project for **IE206** at METU, Department of Industrial Engineering.

## Overview

The model simulates **200 individuals** moving randomly on a **25 × 25 grid** over **400 time steps**.
On each step an individual can:

- become **infected** through contact with an infectious neighbor,
- **recover** with immunity, or
- **die** after a 15-day infectious period (~5% mortality per infection).

Individuals are split into age groups (**<18, 18–65, >65**) so the model can test age-targeted
policies. To reduce the effect of randomness, every scenario is averaged over **20 Monte Carlo runs**.

## Policy scenarios

| Case | Policy |
|------|--------|
| 0 | No intervention (base case) |
| 1 | Isolation policy only, tested at different isolation probabilities (q = 0.25–1.0) |
| 2 | Mobility restriction + partial isolation for ages 18–65 |
| 3 | Mobility restriction combined with isolation for all ages |
| 4 | Adaptive strategies under varying infection probabilities (p = 0.25–0.75) |
| 5 | Custom rate-triggered policy that protects under-18s (schooling) while keeping infections < 20% |

Each strategy is compared on four metrics: **peak active infections**, **cumulative infections**,
**cumulative deaths**, and **total duration of restrictions** (lower is better).

## Key findings

- **Base case:** with no action, ~81% of the population is eventually infected and daily infections peak near 90.
- **Isolation:** higher isolation probability consistently lowers both total infections and deaths, and flattens the peak so the health system copes better.
- **Adaptive custom policy:** the best-performing strategy kept the peak below ~40 (≈20% of the population) and limited deaths to ~4 over 400 days — at the cost of the heaviest restriction burden.
- **Recommendation:** an isolation policy combined with a targeted mobility restriction offers the best trade-off between health outcomes and the economic/social cost of restrictions.

The full analysis, figures, and per-case commentary are in [`report/IE206_Report.pdf`](report/IE206_Report.pdf).

## Repository structure

```
src/
  CASE0/   No intervention (base case)
  CASE1/   Isolation policy at different probabilities
  CASE2/   Mobility restriction + partial isolation (18–65)
  CASE3/   Mobility restriction + isolation (all ages)
report/
  IE206_Report.pdf   Full write-up with figures and analysis
```

Each case folder is self-contained and includes its own `move_revised.m` movement engine.
The adaptive custom policies (Cases 4–5) are described and analyzed in the report.

## Running

Requires **MATLAB** (developed on R2020+). No toolboxes required.

1. Open a case folder in MATLAB (so its local `move_revised.m` is on the path).
2. Run the main script for that case, e.g. `IE206_CASE0.m`, or a `*_WithGraphs.m` script to reproduce the plots.

Simulations are stochastic; re-running produces slightly different values, which is why the report averages multiple runs.

## Authors

Umut Ozkurt and Emircan Ozturk — METU, Department of Industrial Engineering.
