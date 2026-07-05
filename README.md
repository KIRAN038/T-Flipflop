# T Flip-Flop using Verilog HDL

## Overview

This project implements a positive-edge triggered T (Toggle) Flip-Flop using Verilog HDL. The design demonstrates the fundamental behavior of a sequential logic circuit where the output changes only on the rising edge of the clock. The flip-flop performs two operations: **Hold** when the toggle input (`T`) is low and **Toggle** when the toggle input is high. The complement output (`Q̅`) is generated using a continuous assignment statement. The functionality of the design was verified using a Verilog testbench and analyzed through GTKWave.

---

## Objective

The objective of this project is to design, simulate, and verify a positive-edge triggered T Flip-Flop using Verilog HDL and understand the working of sequential circuits.

---

## Features

- Positive-edge triggered sequential circuit
- Behavioral modeling using Verilog HDL
- Hold operation when `T = 0`
- Toggle operation when `T = 1`
- Complement output (`Q̅`) generated using continuous assignment
- Functional verification using a Verilog testbench
- Waveform analysis using GTKWave

---

## Inputs and Outputs

| Signal | Width | Description |
|---------|------|-------------|
| clk | 1-bit | Clock input |
| t | 1-bit | Toggle input |
| q | 1-bit | Flip-Flop output |
| q_b | 1-bit | Complement of output (`Q̅`) |

---

## Working Principle

The T Flip-Flop updates its output only on the **positive edge of the clock**.

- When **T = 0**, the flip-flop retains its previous output (Hold).
- When **T = 1**, the flip-flop toggles its output on every rising edge of the clock.
- The complement output (`Q̅`) always remains the inverse of the output (`Q`).

---

## Truth Table

| Clock Edge | T | Previous Q | Next Q | Operation |
|:----------:|:-:|:----------:|:------:|-----------|
| ↑ | 0 | 0 | 0 | Hold |
| ↑ | 0 | 1 | 1 | Hold |
| ↑ | 1 | 0 | 1 | Toggle |
| ↑ | 1 | 1 | 0 | Toggle |

---

## Waveform Analysis

The simulation waveform verifies the correct operation of the T Flip-Flop.

- At the beginning of the simulation, **T = 0**, so the output `Q` retains its previous value during each positive clock edge.
- When **T** changes to **1**, the output `Q` toggles on every rising edge of the clock.
- The complement output `Q̅` always remains the inverse of `Q`.
- When **T** returns to **0**, the output stops toggling and continues to hold its last state.

The waveform confirms that the implemented Verilog design satisfies the expected behavior of a positive-edge triggered T Flip-Flop.

---

## Project Structure

```
T-Flip-Flop/
│── t_ff.v
│── t_ff_tb.v
│── t_ff.vcd
│── waveform.png
└── README.md
```

---

## Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

---

## Simulation Steps

### Compile

```bash
iverilog -o t_ff_sim t_ff.v t_ff_tb.v
```

### Run

```bash
vvp t_ff_sim
```

### View Waveform

```bash
gtkwave t_ff.vcd
```

---

## Applications

- Binary Counters
- Frequency Dividers
- Toggle Circuits
- Digital Sequential Circuits
- Control Units
- Finite State Machines (FSM)

---

## Learning Outcomes

Through this project, I learned:

- Design of sequential circuits using Verilog HDL.
- Positive-edge triggered operation.
- Difference between Hold and Toggle operations.
- Continuous assignment using `assign`.
- Writing Verilog testbenches.
- Functional simulation using Icarus Verilog.
- Waveform verification using GTKWave.

---

## Author

**Chakkati Kiran Kumari**

GitHub: https://github.com/KIRAN038
