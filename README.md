# Assignment 1: N-Bit Multiplexer Implementation in Verilog

Name: Preeti Rijal
Roll No.:THA079BEI028

## Introduction

This lab focuses on the implementation and verification of an N-bit Multiplexer (MUX) using Verilog Hardware Description Language (HDL). A multiplexer is a combinational logic circuit that selects one of multiple input signals and forwards the selected input to a single output line based on the value of the select signal.

In this assignment, an N-bit 2×1 Multiplexer was designed and simulated. A corresponding testbench was developed to verify the functionality of the design for different input combinations and select signal values.


## Files Included

* `mux.v` – Verilog source code for the N-bit Multiplexer
* `mux_tb.v` – Testbench for simulation and verification
* `README.md` – Project documentation


## Design Description

The multiplexer has the following ports:

### Inputs

* `a` : N-bit input
* `b` : N-bit input
* `sel` : 1-bit select signal

### Output

* `y` : N-bit output

### Functionality

| Select (sel) | Output (y) |
| ------------ | ---------- |
| 0            | a          |
| 1            | b          |

The output follows input `a` when `sel = 0` and input `b` when `sel = 1`.


## Simulation Result

The design was simulated using a Verilog simulator. The waveform verifies that:

* When `sel = 0`, the output follows input `a`.
* When `sel = 1`, the output follows input `b`.
* The output changes correctly with variations in the select signal and input values.

### Waveform

Insert the simulation waveform screenshot below.

![Waveform](waveform.png)

## Conclusion

The N-bit Multiplexer was successfully implemented and verified using Verilog HDL. The simulation results confirm that the multiplexer correctly selects and routes the desired input to the output according to the select signal.
