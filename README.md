# 2:4 Decoder using Verilog HDL

## Overview

This project implements a **2:4 Decoder** using Verilog HDL with Dataflow Modeling.

A 2:4 Decoder takes a 2-bit binary input and activates exactly one of its four outputs based on the input combination. The output is a one-hot encoded value.

## Truth Table

| A1 | A0 | Y0 | Y1 | Y2 | Y3 |
|---|---|---|---|---|---|
| 0 | 0 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 0 | 1 |

## RTL Design

The decoder is implemented using continuous assignments.

### Boolean Expressions

- Y0 = ~A1 & ~A0
- Y1 = ~A1 & A0
- Y2 = A1 & ~A0
- Y3 = A1 & A0

## Module Interface

| Signal | Direction | Width | Description |
|---|---|---|---|
| a1, a0 | Input | 1 bit each | Binary input |
| y0–y3 | Output | 1 bit each | Decoded outputs |

## Simulation and Verification

The design was simulated using:

- **EDA Playground** – Online simulation environment
- **Icarus Verilog** – Verilog simulator
- **EPWave** – Waveform visualization

### Testbench Verification

The testbench applies all four possible input combinations and checks the corresponding decoder outputs.

### Simulation Steps

1. Open EDA Playground.
2. Select Verilog as the language.
3. Select Icarus Verilog as the simulator.
4. Place the RTL code in the Design pane.
5. Place the testbench code in the Testbench pane.
6. Enable Open EPWave after run.
7. Click Run to simulate the design.
8. View the output and waveforms in EPWave.

## Concepts Learned

- Combinational logic design
- Binary decoding
- One-hot output representation
- Boolean expressions
- Dataflow Modeling
- Verilog testbench development
- RTL simulation and waveform analysis

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

