# 2:1 Multiplexer

## Overview
A 2:1 Multiplexer is a combinational digital circuit that selects one of two input signals based on a select line.

## Inputs
- A, B: Data inputs
- S: Select input

## Output
- Y: Selected output

## Boolean Expression
`Y = S' A + S B`

## Truth Table

| S | A | B | Y |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 |

## Files
- `mux2to1.v` – Verilog design
- `mux2to1_tb.v` – Testbench

## Verification
Tested using Verilog simulation with all eight possible input combinations.
