# Assignment 2: Implement 8-bit ALU in Verilog


Name:Preeti Rijal  
Roll No.:THA079BEI028

---

## Lab Introduction

This experiment implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs arithmetic and logical operations on two 8-bit inputs based on a 3-bit select signal. A testbench is used to verify the functionality of each operation through simulation.

---

## Operations Implemented

| Select | Operation |
|---------|-----------|
|000|Addition|
|001|Subtraction|
|010|AND|
|011|OR|
|100|XOR|
|101|NOT A|
|110|Left Shift|
|111|Right Shift|

---

## Project Files

- `alu.v` – 8-bit ALU source code
- `alu_tb.v` – Testbench
- `README.md` – Project documentation

---

## Simulation Result

The waveform below verifies the correct operation of the ALU for all eight operations.

![Waveform](alu_waveform.png)

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Git & GitHub