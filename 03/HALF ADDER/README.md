# Half Adder

## Overview
A Half Adder is a combinational circuit that adds two single-bit binary inputs and produces Sum and Carry outputs.

## Inputs
- A: First binary input
- B: Second binary input

## Outputs
- Sum: XOR of A and B
- Carry: AND of A and B

## Boolean Expressions
- Sum = A XOR B
- Carry = A AND B

## Truth Table

| A | B | Sum | Carry |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## Files
- `half_adder.v` – Verilog design
- `half_adder_tb.v` – Testbench

## Verification
All four possible input combinations are covered by the testbench.
