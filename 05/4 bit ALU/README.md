# 4-bit Arithmetic Logic Unit (ALU)

## Overview
A 4-bit ALU is a combinational digital circuit that performs arithmetic and logical operations on two 4-bit binary inputs.

## Inputs
- A[3:0]: First 4-bit operand
- B[3:0]: Second 4-bit operand
- S1, S0: Operation select lines

## Output
- Result[3:0]: 4-bit operation result

## Operations

| S1 | S0 | Operation | Description |
|---|---|---|---|
| 0 | 0 | Addition | A + B |
| 0 | 1 | Subtraction | A - B |
| 1 | 0 | AND | A & B |
| 1 | 1 | OR | A \| B |

## Design Concept
Addition and subtraction share the same adder circuit. Subtraction is implemented using 2's complement:
A - B = A + (~B) + 1

Bitwise AND and OR are implemented using logic operations.

## Files
- `alu_4bit.v` – Verilog RTL design
- `alu_4bit_tb.v` – Testbench

## Verification
The testbench checks all four supported operations using simulation.

## Tools
- Verilog HDL
- Icarus Verilog
- EPWave
