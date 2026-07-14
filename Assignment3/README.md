# Assignment 3: Implement Control Unit + Instruction Memory + 8×8 Register File in Verilog

Name: Preeti Rijal
Roll No.: THA079BEI028

## Lab Introduction

This experiment implements the Control Unit, Instruction Memory, and 8×8 Register File of a simple 8-bit processor using Verilog HDL. Each module is designed and verified independently using dedicated testbenches. Simulation waveforms are generated to validate the functionality of instruction decoding, instruction fetching, and register read/write operations.

---

## Modules Implemented

### 1. Control Unit

The Control Unit decodes the instruction opcode and generates the necessary control signals required for processor operation, including ALU control, register write enable, memory control, and branch control.

### 2. Instruction Memory

The Instruction Memory stores program instructions and outputs the corresponding instruction for a given address.

### 3. 8×8 Register File

The Register File consists of eight 8-bit registers used for temporary data storage. It supports register read and write operations through control signals.


## Project Files

* `control_unit.v` – Control Unit implementation
* `control_unit_tb.v` – Control Unit testbench
* `instruction_memory.v` – Instruction Memory implementation
* `instruction_memory_tb.v` – Instruction Memory testbench
* `register_file.v` – 8×8 Register File implementation
* `register_file_tb.v` – Register File testbench
* `README.md` – Project documentation


## Simulation Results

Simulation waveforms verify the correct functionality of all implemented modules.

### Control Unit

![Control Unit Waveform](control_unit_tb_waveform.png)

### Instruction Memory

![Instruction Memory Waveform](instruction_memory_tb_waveform.png)

### Register File

![Register File Waveform](register_file_tb_waveform.png)


## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Git & GitHub
