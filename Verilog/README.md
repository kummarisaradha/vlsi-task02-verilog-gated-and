# Task 02 - Write Verilog (VLSI Design Internship, Swynex)

Synthetic practice case (fictional). Module: `gated_and`, a small synthesizable combinational block.

## Repository layout
| Path | Purpose |
|---|---|
| `src/gated_and.v` | Verilog source (main deliverable) |
| `tb/tb_gated_and.v` | Self-checking testbench |
| `data/practice-data.csv` | Supplied practice input (16 records, 6 fields) |
| `data/data-dictionary.csv` | Field meanings |
| `data/validation-template.csv` | Original blank template |
| `sim/run_check.py` | Reproducible 4-state check that reads the real `assign` from `src/gated_and.v` |
| `sim/model_log.txt` | Output of `run_check.py` (evidence) |
| `validation/validation.csv` | Filled template: T01 normal, T02 missing input, T03 constraint violation |
| `validation/validation_full_16_cases.csv` | All 16 practice rows with expected/observed/result |
| `docs/submission-checklist.md` | Checklist status |

## Behaviour
From `practice-data.csv`, `expected_output = 1` only for T08 (reset=0, enable=1, input_a=1, input_b=1).
`y = ~reset & enable & input_a & input_b`

- Constraint (documented): reset has priority; reset=1 forces y=0.
- Missing input: an undriven (Z/X) input gives y = X; it is never silently replaced.

## Workflow (original -> output)
`data/practice-data.csv` -> truth table -> `src/gated_and.v` -> checked by `tb/tb_gated_and.v` (and `sim/run_check.py`) -> logs -> `validation/*.csv`

## Reproduce
```
# Real simulator (recommended; confirms the testbench)
iverilog -o sim.out src/gated_and.v tb/tb_gated_and.v
vvp sim.out | tee sim/sim_log.txt

# Python 4-state check (no simulator needed)
python3 sim/run_check.py | tee sim/model_log.txt
```

## Assumptions and limitations
- Combinational, active-high reset, no clock (practice data has none).
- case_id kept as text; field names as in the data dictionary.
- **Observed results in `validation/` come from `sim/run_check.py`, which evaluates the actual `assign` line with Verilog 0/1/X rules. `tb/tb_gated_and.v` was written but not executed in the authoring environment (no Verilog simulator available). Run the iverilog commands above to confirm and add `sim/sim_log.txt`.**
- Inputs are synthetic; no credentials or personal data.
