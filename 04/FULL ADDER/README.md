# Full Adder

## Overview
A Full Adder is a combinational circuit that adds three 1-bit binary inputs and generates Sum and Carry outputs.

## Inputs
- A: First binary input
- B: Second binary input
- Cin: Carry input

## Outputs
- Sum: Sum output
- Cout: Carry output

## Boolean Expressions
- Sum = A XOR B XOR Cin
- Cout = AB + BCin + ACin

## Truth Table

| A | B | Cin | Sum | Cout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Files
- `full_adder.v` – Verilog design
- `full_adder_tb.v` – Testbench

## Verification
All eight possible input combinations are covered by the testbench.
