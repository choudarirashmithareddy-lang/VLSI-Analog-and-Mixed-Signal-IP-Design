# Sequential Logic using TL-Verilog and Makerchip

##  Introduction

This repository contains the concepts and practical exercises covered in the RISC-V workshop on **Sequential Logic using TL-Verilog and Makerchip**.

### Topics Covered
- Introduction to Sequential Logic
- Clock Signal
- D Flip-Flop
- Reset Signal
- State and Next State
- Combinational Logic vs Sequential Logic
- Fibonacci Series Circuit
- Free-Running Counter
- Values and Constants in Verilog
- Sequential Calculator

---

##  Introduction to Sequential Logic

Sequential logic is a type of digital logic in which the output depends on:
1. Current inputs.
2. Previous state of the circuit.

Unlike combinational logic, sequential circuits have memory elements that store information.

**Sequential logic is controlled by a clock signal.**

### Clock Signal

A clock is a periodic signal that controls when the state of a sequential circuit changes.

The clock has two important transitions:
- Rising edge: Transition from 0 to 1.
- Falling edge: Transition from 1 to 0.

In this workshop, we primarily use the rising edge of the clock.

---

## D Flip-Flop

A D Flip-Flop is a basic memory element used in sequential circuits.

It stores one bit of information, either 0 or 1.

### Working Principle

1. The D input receives the next-state value.
2. When the rising edge of the clock arrives, the D input value is transferred to the output.
3. The flip-flop holds that value until the next active clock edge.

### D Flip-Flop Operation

| Clock | D Input | Q Output |
|---|---|---|
| Rising edge | 0 | 0 |
| Rising edge | 1 | 1 |
| No rising edge | Changes | Holds previous value |

**Important:** A D flip-flop transfers the next state to the current state on the rising edge of the clock.

### Applications
- Registers
- Counters
- Memory circuits
- Sequential circuits
- State machines

---

## Reset Signal

Every sequential circuit requires a reset mechanism to initialize the circuit into a known state.

A reset signal is used to bring flip-flops and other sequential elements into a predefined state.

### Why Reset Is Required?

When a circuit starts operating, its initial state may be unknown.

Reset initializes the circuit so that its operation begins from a known condition.

For example:
- A counter can be initialized to zero.
- A calculator can be initialized to zero.
- A Fibonacci circuit can be initialized with starting values of one.

After reset is released, the circuit begins normal operation.

---

##  State and Next State

The complete sequential circuit can be viewed as a state machine.

There are two important concepts:

**Current State:**
The value currently stored in the flip-flop.

**Next State:**
The value calculated by the combinational logic that will be stored at the next active clock edge.

### Working

1. Current state is provided to combinational logic.
2. Combinational logic performs the required operation.
3. The result becomes the next state.
4. At the rising edge of the clock, the next state becomes the current state.
5. The process repeats every clock cycle.

### Basic Sequential Circuit Structure

Input → Combinational Logic → Next State → D Flip-Flop → Current State

The current state is fed back into the combinational logic.

---

##  Combinational Logic vs Sequential Logic

| Combinational Logic | Sequential Logic |
|---|---|
| Output depends on present inputs. | Output depends on present inputs and previous state. |
| Does not store previous values. | Stores previous values. |
| Does not require a clock. | Generally controlled by a clock. |
| Uses logic gates. | Uses logic gates and memory elements. |
| Example: Adder, Multiplexer. | Example: Counter, Register. |

---

##  Fibonacci Series Circuit

The Fibonacci series is a sequence in which each new number is obtained by adding the two previous numbers.

### Fibonacci Series

1, 1, 2, 3, 5, 8, 13, 21, 34, ...

### Mathematical Expression

F(n) = F(n-1) + F(n-2)

Initial values:

F(0) = 1

F(1) = 1

### Working of the Circuit

The circuit uses flip-flops to store the previous two values.

For example:

| Clock Cycle | Previous Values | New Value |
|---|---|---|
| Initial | 1, 1 | 1, 1 |
| 1 | 1, 1 | 2 |
| 2 | 2, 1 | 3 |
| 3 | 3, 2 | 5 |
| 4 | 5, 3 | 8 |
| 5 | 8, 5 | 13 |

At every rising edge of the clock, the stored values move forward.

### Importance of Reset

Reset is required to initialize the Fibonacci circuit with starting values of one.

During reset, the circuit loads the initial values instead of performing the addition.

---

## Lab 1: Free-Running Counter

### Objective

To design a free-running counter using TL-Verilog and Makerchip.

### Working Principle

A counter starts from zero and increments its value by one during every clock cycle.

Sequence:

0 → 1 → 2 → 3 → 4 → 5 → 6 → ...

### TL-Verilog Code

```verilog
\TLV
   $count[31:0] = $reset ? 0 : (>>1$count + 1);
```

### Code Explanation

- `$count[31:0]`: Defines a 32-bit counter.
- `$reset`: Reset signal.
- `0`: Initial counter value.
- `>>1$count`: Previous cycle's counter value.
- `+ 1`: Increments the counter by one.

### Expected Output

| Clock Cycle | Counter Value |
|---|---|
| Reset | 0 |
| 1 | 1 |
| 2 | 2 |
| 3 | 3 |
| 4 | 4 |
| 5 | 5 |

### Result

The free-running counter increments its value by one in every clock cycle after reset is released.

---

## Values and Constants in Verilog

In hardware design, values can be represented using different numbers of bits.

Unlike software programming, hardware allows signals to have different bit widths depending on the requirement.

### Verilog Constant Representation

The general format is:

`<Number of Bits>'<Number Format><Value>`

The format specifies:
- Number of bits
- Number representation
- Actual value

### Number Formats

| Character | Representation |
|---|---|
| b | Binary |
| d | Decimal |
| h | Hexadecimal |

### Examples

```verilog
4'b1010
```
A 4-bit binary value.

```verilog
8'd25
```
An 8-bit decimal value.

```verilog
16'h00FF
```
A 16-bit hexadecimal value.

```verilog
1'b1
```
A single-bit value of one.

```verilog
1'b0
```
A single-bit value of zero.

### Special Values

**Don't Care / Unknown Value (X)**

X represents an unknown logic value in Verilog simulation.

It can help identify problems when an unknown value propagates through the circuit.

**Wildcard / Don't Care Value (Z)**

Z represents a high-impedance state.

It is used in situations such as tri-state signals.

### Automatic Width Adjustment

In the workshop's tool configuration, values may be automatically extended with zeros or truncated to match the width of the destination signal.

Therefore, it is important to carefully specify the required bit width.

### Verilator Simulator

Makerchip uses Verilator for simulation.

Important point:

Verilator supports two-state simulation in this workshop environment, meaning it primarily works with:
- 0
- 1

It does not provide normal four-state X/Z simulation behavior.

---

## Lab 2: Sequential Calculator

### Objective

To modify the previously designed calculator into a sequential calculator that remembers the result of the previous calculation.

### Introduction

A traditional calculator remembers the previous result and uses it for the next calculation.

For example:

1. Enter 5 + 2 = 7.
2. Enter + 3.
3. The calculator uses the previous result, 7.
4. The new result becomes 10.

To implement this behavior in hardware, we need a flip-flop to store the previous result.

### Basic Architecture

The sequential calculator consists of:

1. Previous result storage using flip-flops.
2. Arithmetic logic operations.
3. Multiplexer to select the operation.
4. Reset logic.
5. Clock signal.

### Operations

The calculator supports:

| Operation Code | Operation |
|---|---|
| 0 | Addition |
| 1 | Subtraction |
| 2 | Multiplication |
| 3 | Division |

### Input and Output Signals

| Signal | Width | Description |
|---|---|---|
| `$val1` | 32 bits | Previous calculation result |
| `$val2` | 32 bits | Second operand |
| `$op` | 2 bits | Operation selection |
| `$sum` | 32 bits | Addition result |
| `$diff` | 32 bits | Subtraction result |
| `$prod` | 32 bits | Multiplication result |
| `$quot` | 32 bits | Division result |
| `$out` | 32 bits | Final calculation result |
| `$reset` | 1 bit | Reset signal |

### Working Principle

1. The calculator receives two operands.
2. Arithmetic operations are performed.
3. The multiplexer selects the required operation.
4. The selected result is stored in the flip-flop.
5. The stored result becomes the first operand for the next calculation.
6. This process repeats every clock cycle.

### Sequential Calculator Concept

The previous output is fed back as the first input.

`$val1[31:0] = >>1$out;`

This means that the calculator uses the previous cycle's output as its current first operand.

### Reset Operation

When reset is asserted, the calculator output is initialized to zero.

This works like the clear button on a traditional calculator.

### Expected Example

| Clock Cycle | Operation | Result |
|---|---|---|
| Initial | Reset | 0 |
| 1 | 5 + 2 | 7 |
| 2 | 7 + 3 | 10 |
| 3 | 10 - 4 | 6 |
| 4 | 6 × 2 | 12 |

**Note:** These are illustrative calculations demonstrating how the previous result is reused.

---

## 11. Important Concepts Learned

| Concept | Description |
|---|---|
| Sequential Logic | Logic that stores previous state. |
| Clock | Controls state transitions. |
| Rising Edge | Transition from 0 to 1. |
| D Flip-Flop | Stores one bit of information. |
| Reset | Initializes a circuit to a known state. |
| Current State | Value currently stored. |
| Next State | Value that will be stored at the next clock edge. |
| Feedback | Uses previous output as an input. |
| Counter | Increments its value every clock cycle. |
| Fibonacci Circuit | Generates a Fibonacci sequence. |
| Multiplexer | Selects one of multiple inputs. |
| Verilator | Simulator used in Makerchip. |

---

## 12. Conclusion

Through this workshop, I learned the fundamentals of sequential digital logic using TL-Verilog and Makerchip.

I understood how clock signals control the operation of flip-flops, how reset initializes sequential circuits, and how current-state and next-state values work together.

I also studied the implementation of a Fibonacci series circuit and a free-running counter.

Finally, I learned how to represent constants in Verilog and how to modify a combinational calculator into a sequential calculator using flip-flops and feedback.

These concepts provide a foundation for designing more advanced digital systems, processors, registers, counters, and control units used in RISC-V processor architecture.

---

## Tools Used

- **TL-Verilog**
- **Makerchip IDE**
- **Verilator Simulator**
- **Waveform Viewer**

## Learning Outcome

Successfully understood the basic concepts of sequential logic and the use of flip-flops, clock signals, reset signals, and feedback in digital circuit design.

