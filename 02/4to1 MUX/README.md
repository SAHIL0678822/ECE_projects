# 4:1 Multiplexer

## Overview
A 4:1 Multiplexer is a combinational circuit that selects one of four input signals and forwards it to a single output using two select lines.

## Inputs
- I0, I1, I2, I3: Data inputs
- S1, S0: Select lines

## Output
- Y: Selected output

## Boolean Expression
Y = I0S1'S0' + I1S1'S0 + I2S1S0' + I3S1S0

## Selection Table

| S1 | S0 | Output |
|---|---|---|
| 0 | 0 | I0 |
| 0 | 1 | I1 |
| 1 | 0 | I2 |
| 1 | 1 | I3 |

## Files
- `mux4to1.v` – Verilog design
- `mux4to1_tb.v` – Testbench

## Verification
The testbench checks all four select-line combinations.
