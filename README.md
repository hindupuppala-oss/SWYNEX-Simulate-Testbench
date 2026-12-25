# Task 03: Simulate testbench (synthetic data)

## Files
- `tb_task03.v`: testbench (deliverable)
- `controller.v`: design under test, from Task 02
- `practice-data.csv`, `data-dictionary.csv`, `validation-template.csv`: original inputs
- `validation-results.csv`: validation record
- `sim-screenshot.jpg`: simulation evidence
- `task03-report.pdf`: report

## Steps
On EDA Playground put `tb_task03.v` in the testbench pane and `controller.v` in the design pane,
upload `practice-data.csv`, select Icarus Verilog and Run. Tick "Open EPWave after run" for the waveform.

Local: `iverilog -g2012 -o sim tb_task03.v controller.v && vvp sim`

## Changes from Task 02
Waveform dump added. The missing-input case now parses a synthetic CSV row with an empty field.

## Assumptions
reset is active high. All inputs must be 0 or 1. The logic is combinational.

## Limitations
x and z exist only in simulation. No timing or hardware verification.

## Results
EDA Playground, Icarus Verilog 12.0, `-Wall -g2012`: rows=16, failures=0; V1, V2, V3 passed. The screenshot shows rows T08 to T16, V1 to V3 and the row count. All data is synthetic.
