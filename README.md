# Task 01: Specify Logic (Simulated Digital Controller)

## Logic
output = (~reset) & enable & input_a & input_b

| reset | enable | input_a | input_b | output |
|---|---|---|---|---|
| 1 | X | X | X | 0 |
| 0 | 0 | X | X | 0 |
| 0 | 1 | 0 | X | 0 |
| 0 | 1 | 1 | 0 | 0 |
| 0 | 1 | 1 | 1 | 1 |

(X = don't care). Full 16-row table: truth_table.csv

## Clock and reset assumptions
- Purely combinational logic; no clock (the data has no clock field).
- reset is active-high, level-sensitive, and overrides all other inputs.

## Constraints and missing values
- Inputs are single bits (0 or 1).
- Documented rule: enable should not be asserted during reset. If it is, output stays 0.
- Missing inputs are represented as x and are not replaced with 0.

## Tools and steps
1. Read practice-data.csv (synthetic, 16 records) and derived the logic.
2. Compared the formula with all 16 records using a Python script: 16/16 match.
3. Ran testbench.sv on EDA Playground, Icarus Verilog 12.0, options -Wall -g2012 (29 Dec 2026).
4. Recorded results in validation.csv; screenshot in simulation_log.jpg.

To reproduce: paste testbench.sv into testbench.sv on EDA Playground, leave design.sv empty, select Icarus Verilog 12.0, and Run.

## Changes to original data
None. Original files (practice-data.csv, data-dictionary.csv, validation-template.csv) are unchanged.

## Limitations
- The simulator ran 3 cases only; the 16-row check was done with the formula, not in Verilog.
- A missing input gives x only when no other input already forces the output to 0.
- Timing and gate delays are not modelled.
