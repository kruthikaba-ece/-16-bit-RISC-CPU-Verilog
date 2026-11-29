# 16-Bit RISC CPU in Verilog

## Aim
To design and verify a 16-bit RISC CPU in Verilog HDL to execute arithmetic, logical and memory instructions for embedded applications.

## Features
- 16-bit Data Path
- 8 Registers (R0-R7)
- Instructions: ADD, SUB, AND, OR, LOAD, STORE, JUMP
- Single Cycle Execution

## Architecture
PC -> Instruction Memory -> Decoder -> Register File -> ALU -> Data Memory

## Files
- `risc_cpu.v` - Main CPU Design
- `risc_cpu_tb.v` - Testbench

## How to Run
1. Open in EDA Playground
2. Select Icarus Verilog
3. Run - Check Waveform

## Result
- ADD: 5 + 3 = 8 ✅
- SUB: 5 - 3 = 2 ✅
- CPU Verified Successfully

## Team
- Kruthika - Main Design
- Prathiksha - Testbench & Verification

## Tools Used
Verilog HDL, EDA Playground, EPWave
