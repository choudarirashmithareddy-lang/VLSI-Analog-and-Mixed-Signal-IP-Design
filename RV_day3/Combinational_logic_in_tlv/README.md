##  Digital Logic, TL-Verilog, Makerchip and RISC-V Processor Design

---

##  Introduction

The VSD RISC-V Design Workshop focuses on understanding digital hardware design from the fundamentals and gradually building a RISC-V processor.

The workshop is led by the founder of **Redwood EDA**, who has approximately 20 years of circuit-design experience at Intel.

The main objective is to understand how digital logic circuits are designed and how these circuits are combined to build a processor.

The workshop introduces **TL-Verilog (Transaction-Level Verilog)** and the **Makerchip IDE** for designing and simulating digital hardware.

### Main Objective

To understand the complete journey from basic digital logic gates to designing a pipelined RISC-V CPU.

---

##  Workshop Roadmap

The workshop is organized into five days.

| S.NO. | Topics |
|---|---|
|  1 | Digital logic fundamentals and introduction to TL-Verilog |
|  2 | Combinational logic, sequential logic and Makerchip |
|  3 | Introduction to RISC-V processor design and implementation |
|  4 | Development of a RISC-V CPU supporting a subset of the instruction set |
|  5 | Pipelining concepts and expansion towards the full RISC-V instruction set |

### Overall Learning Path

1. Understand digital logic.
2. Learn TL-Verilog.
3. Practice using Makerchip.
4. Design combinational circuits.
5. Understand sequential circuits.
6. Learn processor architecture.
7. Implement a basic RISC-V CPU.
8. Understand pipelining.
9. Extend the processor towards the full instruction set.

---

#  DIGITAL LOGIC FUNDAMENTALS

## Introduction to Digital Logic

Digital logic is the foundation of digital electronic systems.

Digital circuits operate using two binary values:

- Logic 0 – LOW
- Logic 1 – HIGH

Digital logic is used in processors, memory systems, controllers, computers and embedded systems.

A digital circuit is constructed using logic gates.

##  Basic Logic Gates

The workshop introduces the basic logic gates used in digital circuit design.

### AND Gate

The output is HIGH only when all inputs are HIGH.

Boolean expression:

```text
Y = A & B
```

### OR Gate

The output is HIGH when at least one input is HIGH.

Boolean expression:

```text
Y = A | B
```

###  NOT Gate

The NOT gate produces the complement of its input.

Boolean expression:

```text
Y = ~A
```

###  NAND Gate

NAND is the complement of the AND operation.

```text
Y = ~(A & B)
```

### NOR Gate

NOR is the complement of the OR operation.

```text
Y = ~(A | B)
```

### XOR Gate

The output is HIGH when the two inputs are different.

```text
Y = A ^ B
```

### XNOR Gate

The output is HIGH when both inputs are equal.

```text
Y = ~(A ^ B)
```

### Truth Table

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

### Important Concept: Universal Gates

NAND and NOR are called universal gates.

Any basic logic circuit can be implemented using only NAND gates or only NOR gates.

---

## 5. Boolean Algebra and Operators

Boolean algebra is used to represent and simplify digital logic expressions.

Common operators used in hardware design include:

| Operator | Operation |
|---|---|
| `~` | NOT |
| `&` | AND |
| `|` | OR |
| `^` | XOR |

These operators are used to describe the behavior of digital circuits in Verilog-style hardware descriptions.

---

# COMBINATIONAL CIRCUITS

## Combinational Logic

A combinational circuit is a digital circuit whose output depends only on its present inputs.

It does not store previous input values.

Examples:

- Adders
- Multiplexers
- Encoders
- Decoders
- Arithmetic circuits

## 7. Half Adder

A half adder adds two binary input bits.

**Inputs:** A, B

**Outputs:** Sum, Carry

Equations:

```text
Sum   = A ^ B
Carry = A & B
```

Truth table:

| A | B | Sum | Carry |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

## 8. Full Adder

A full adder adds three binary inputs.

**Inputs:**
- A
- B
- Cin (Carry input)

**Outputs:**
- Sum
- Cout (Carry output)

Boolean equations:

```text
Sum = A ^ B ^ Cin

Cout = (A & B) | (A & Cin) | (B & Cin)
```

Example:

```text
  1
  1
+ 1
----
 11
```

The binary result is `11`, which represents decimal 3.

## Ripple Carry Adder

A ripple carry adder is constructed by connecting multiple full adders.

The carry output of one full adder is connected to the carry input of the next full adder.

This allows the circuit to add multi-bit binary numbers.

The carry propagates from one stage to the next.

**Important:** Ripple carry adders are simple to construct, but carry propagation can increase the delay as the number of bits increases.

---

# MULTIPLEXERS

##  Multiplexer (MUX)

A multiplexer is a combinational circuit that selects one input from multiple inputs and sends the selected input to the output.

The selection is controlled by select signals.

###  2:1 Multiplexer

A 2:1 MUX has:

- Two data inputs: X1 and X2
- One select input: S
- One output: F

Expression:

```text
F = S ? X1 : X2
```

Operation:

- If S = 0, output is X2.
- If S = 1, output is X1.

###  Multiplexer Truth Table

| S | X1 | X2 | Output F |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 |

The selected input determines the output.

###  Vector Multiplexer

A multiplexer can select multi-bit data, not just a single bit.

Example TL-Verilog-style expression:

```text
$out = $sel ? $in1 : $in2;
```

Here, `$in1` and `$in2` can represent multi-bit signals.

###  Chained Ternary Multiplexer

Multiple conditions can be combined using chained ternary operators.

General syntax:

```text
$out = $sel1 ? $in1 :
       $sel2 ? $in2 :
               $in3;
```

This selects an output based on the conditions.

###  One-Hot Selection

In one-hot selection, each input is controlled by a separate select signal.

For example, a 4:1 multiplexer can be represented using four selection conditions.

Care must be taken with priority selection: chained ternary expressions select the first true condition, whereas a one-hot design assumes the selection signals are mutually exclusive.

---

# TL-VERILOG AND MAKERCHIP

##  Introduction to TL-Verilog

TL-Verilog stands for Transaction-Level Verilog.

It provides a way to describe hardware designs using a higher-level, more structured approach.

It is used in this workshop to understand digital hardware design and gradually develop processor architectures.

### Why TL-Verilog?

- Helps describe digital hardware.
- Supports structured hardware design.
- Makes it easier to understand pipelines.
- Can be used to build processor designs.
- Works with the Makerchip online development environment.

## Introduction to Makerchip IDE

Makerchip is an online platform used to write, compile, simulate and analyze hardware designs.

Website:

https://makerchip.com

Workshop environments mentioned:

- https://51.makerchip.com
- https://52.makerchip.com

### Main Features of Makerchip

1. **Code Editor:** Used to write TL-Verilog code.
2. **Diagram View:** Helps visualize the hardware design.
3. **Waveform Viewer:** Displays signal values over simulation time.
4. **Log Window:** Shows compilation messages and errors.
5. **Nav-TLV:** Helps navigate the TL-Verilog design.
6. **Simulation:** Allows users to check the behavior of the circuit.

### Makerchip Workflow

1. Open Makerchip.
2. Create or open a project.
3. Write the TL-Verilog code.
4. Compile the design.
5. Check the diagram.
6. Run the simulation.
7. Inspect the waveform.
8. Check the log for errors.
9. Correct the code if necessary.
10. Save the project.

Projects can also be saved, bookmarked and cloned for further experimentation.

---

#  MAKERCHIP LAB EXERCISES

##  Lab 1 – Explore Makerchip

**Objective:** To understand the Makerchip development environment.

Activities:

- Open the Makerchip platform.
- Explore the code editor.
- Understand the diagram view.
- Explore the waveform window.
- Observe compilation messages.
- Understand the Log and Nav-TLV panels.
- Save and reopen a project.

**Result:** Familiarization with the Makerchip IDE.

##  Lab 2 – Inverter Design

**Objective:** To design and simulate a NOT gate.

An inverter produces the complement of the input.

Boolean expression:

```text
Y = ~A
```

Truth table:

| Input A | Output Y |
|---|---|
| 0 | 1 |
| 1 | 0 |

**Result:** The inverter operation is verified through simulation.

##  Lab 3 – Basic Logic Gates

**Objective:** To implement and understand basic logic gates.

Gates studied:

- AND
- OR
- NOT
- NAND
- NOR
- XOR
- XNOR

**Result:** The output behavior of basic logic gates is understood using their Boolean expressions and truth tables.

## Lab 4 – Vector Addition

**Objective:** To perform arithmetic operations on multi-bit signals.

Example expression:

```text
$out[4:0] = $in1[3:0] + $in2[3:0];
```

Explanation:

- `$in1[3:0]` represents a 4-bit input.
- `$in2[3:0]` represents another 4-bit input.
- Both inputs are added.
- `$out[4:0]` stores the 5-bit result, including a possible carry.

**Why 5 bits?**

The maximum sum of two 4-bit unsigned numbers is:

```text
15 + 15 = 30
```

Decimal 30 requires 5 binary bits.

**Result:** Multi-bit vector addition is understood.

##  Lab 5 – Single-Bit Multiplexer

**Objective:** To design a 2:1 multiplexer.

Example:

```text
$out = $sel ? $in1 : $in2;
```

Explanation:

- `$sel` is the selection signal.
- `$in1` is selected when `$sel` is 1.
- `$in2` is selected when `$sel` is 0.

**Result:** The output changes according to the select signal.

##  Lab 6 – Multi-Bit Multiplexer

**Objective:** To understand how a MUX selects multi-bit data.

The same selection concept is applied to vectors.

Example:

```text
$out = $sel ? $in1 : $in2;
```

Here, the inputs and output can be multi-bit signals.

**Result:** Multi-bit data selection is understood.

##  Lab 7 – Chained Ternary MUX

**Objective:** To implement selection among multiple inputs using ternary expressions.

Example:

```text
$out = $sel1 ? $in1 :
       $sel2 ? $in2 :
               $in3;
```

This design demonstrates conditional selection among multiple inputs.

**Result:** Multiple input selection using chained ternary operators is understood.

##  Lab 8 – 32-Bit Combinational Calculator

**Objective:** To design a combinational calculator using arithmetic operations.

The calculator performs:

1. Addition
2. Subtraction
3. Multiplication
4. Division

### Working Principle

The arithmetic operations are performed in parallel, and a multiplexer selects the required result.

Basic block-level flow:

```text
          Input A
             |
             +----------------------+
             |          |           |
          Addition  Subtraction  Multiplication
             |          |           |
             +----------+-----------+
                        |
                  Division
                        |
                Result Selection
                        |
                       MUX
                        |
                      Output
```

### Important Design Considerations

- Use 32-bit data paths for the calculator result.
- Extend smaller input values to the required width before performing operations.
- Ensure arithmetic results have sufficient bit width.
- Select the correct result using the operation-selection signal.
- Handle division by zero separately to avoid an invalid division result.
- Use the waveform viewer to verify the output.

### Simulation and Verification

Test different input values and operation selections.

Check:
- Addition result.
- Subtraction result.
- Multiplication result.
- Division result.
- Output selection.
- Correct signal widths.

**Result:** The working principle of a 32-bit combinational calculator is understood.

---

#  SIMULATION AND DEBUGGING

##  Understanding Waveforms

A waveform is a graphical representation of signal values over time.

It helps verify whether a digital circuit behaves as expected.

Using Makerchip's waveform viewer, we can:

- Observe input signals.
- Observe output signals.
- Check select signals.
- Verify arithmetic results.
- Identify unexpected signal behavior.

## Compilation and Debugging

The following workflow is used when designing a circuit:

1. Write the TL-Verilog code.
2. Compile the design.
3. Check for syntax errors.
4. Observe the hardware diagram.
5. Run the simulation.
6. Inspect the waveform.
7. Check the log messages.
8. Correct errors and simulate again.

### Important Makerchip Features

| Feature | Purpose |
|---|---|
| Editor | Write the design |
| Compile | Check and process the code |
| Diagram | Visualize the hardware |
| Waveform | Verify signal behavior |
| Log | Identify errors and messages |
| Nav-TLV | Navigate the design |

---

#  IMPORTANT CONCEPTS

## 27. Important Terms

| Term | Meaning |
|---|---|
| Digital Logic | Logic based on binary values |
| Logic Gate | Circuit that performs a Boolean operation |
| Boolean Algebra | Mathematical representation of logic |
| Combinational Circuit | Output depends on present inputs |
| Sequential Circuit | Output depends on present inputs and stored state |
| Full Adder | Adds three binary input bits |
| Ripple Carry Adder | Multiple connected full adders |
| Multiplexer | Selects one input from multiple inputs |
| Vector | Group of bits |
| TL-Verilog | Hardware design language |
| Makerchip | Online hardware design and simulation platform |

---

# LEARNING OUTCOMES

##  What I Learned

Through the workshop sessions and exercises, I gained an understanding of:

1. Digital logic fundamentals.
2. Binary logic and Boolean algebra.
3. Different types of logic gates.
4. Universal gates.
5. Half adder and full adder operation.
6. Ripple carry adder architecture.
7. Multiplexer operation.
8. Vector-based arithmetic.
9. TL-Verilog fundamentals.
10. Makerchip IDE and its features.
11. Hardware simulation and waveform analysis.
12. Compilation and debugging.

---

# 29. Conclusion

The VSD RISC-V Design Workshop provides a practical introduction to digital hardware design, beginning with basic logic gates and progressing towards processor architecture.

Using TL-Verilog and Makerchip, the workshop demonstrates how simple digital circuits can be combined to create more complex hardware systems.

The exercises involving adders, multiplexers, vector arithmetic and a combinational calculator help develop the foundation required for understanding CPU design.

The overall workshop roadmap progresses from digital logic to a RISC-V processor, with the eventual goal of understanding and implementing a pipelined CPU.

---

## 30. References and Learning Platforms

- Makerchip: https://makerchip.com
- Makerchip Workshop Environment: https://51.makerchip.com
- Makerchip Workshop Environment: https://52.makerchip.com
- Redwood EDA: https://redwoodeda.com

---

**Main Technologies:** TL-Verilog, Makerchip and RISC-V  
**Main Focus:** Digital Logic Design and Processor Architecture  
**Final Goal:** Understanding the design of a pipelined RISC-V CPU
