# RV Day 3 – Digital Logic with TL-Verilog and Makerchip

## 📌 Overview

This repository documents my learning and practical implementation of digital logic concepts using **TL-Verilog and Makerchip IDE** as part of the RISC-V Design Program.

The session covers pipeline design, validity, clock gating, sequential logic, state retention, calculator implementation and single-value memory.

The concepts are explored through practical examples, simulations, circuit diagrams and waveform analysis.

## 🛠️ Tools and Technologies

- TL-Verilog
- Makerchip IDE
- SystemVerilog
- Verilator
- Makerchip Waveform Viewer
- Git and GitHub

---

# 1. Clock Gating

## Introduction

Clock gating is a power-saving technique used in digital circuits to reduce dynamic power consumption.

A clock signal continuously switches between HIGH and LOW states. These transitions consume power, especially when the clock is distributed throughout a chip.

Clock gating prevents unnecessary clock pulses from reaching flip-flops when the data is not meaningful.

## Working Principle

- When data is valid, the clock is enabled.
- When data is invalid, unnecessary clock activity can be avoided.
- Clock gating reduces switching activity and dynamic power consumption.

## Relationship Between Validity and Clock Gating

| Validity | Meaning |
|---|---|
| 1 | Data is meaningful |
| 0 | Data is not meaningful |

## Advantages

1. Reduces dynamic power consumption.
2. Minimizes unnecessary switching activity.
3. Improves power efficiency.
4. Useful in low-power VLSI designs.

**Key Learning:** Validity information can be used to identify when circuit operations are meaningful and help implement clock gating.

---

# 2. Pythagoras Pipeline Calculator

## Introduction

The initial example implements Pythagoras's theorem using a three-stage pipeline.

The mathematical formula is:

C = √(A² + B²)

The inputs A and B are 4-bit values.

## Pipeline Stages

| Stage | Operation | Description |
|---|---|---|
| Stage 1 | A² and B² | Square both inputs |
| Stage 2 | Addition | Add the squared values |
| Stage 3 | Square root | Calculate the distance C |

## Pipeline Working

1. Receive input values A and B.
2. Calculate A² and B².
3. Add both squared values.
4. Calculate the square root.
5. Produce the final distance C.

## Important Concepts

- Pipeline stages
- Arithmetic operations
- Signal width
- Data propagation
- Pipeline timing

---

# 3. Understanding TL-Verilog File Structure

The lecture introduces the structure of a TL-Verilog source file.

## Important Elements

| Element | Purpose |
|---|---|
| `\TLV_version` | Specifies TL-Verilog version |
| `\SV` | Identifies SystemVerilog code |
| `M4` | Macro processing |
| `m4_makerchip_module` | Defines the Makerchip module |
| `\TLV` | Contains TL-Verilog design logic |

## Macros

Macros allow reusable code definitions.

The `m4_makerchip_module` macro expands into a SystemVerilog module definition required by Makerchip.

The expanded code can be inspected through the Nav-TLV view.

---

# 4. Distance Accumulator Using Pythagoras Pipeline

## Objective

Extend the existing Pythagoras calculator to calculate multiple distances and accumulate them into a total distance.

Instead of calculating only one distance, the circuit repeatedly calculates new distances and adds them to the previous total.

## Mathematical Expression

New Total Distance = Previous Total Distance + New Distance

Where:

C = √(A² + B²)

## Pipeline Stages

| Stage | Operation |
|---|---|
| Stage 1 | Calculate A² and B² |
| Stage 2 | Add A² and B² |
| Stage 3 | Calculate square root |
| Stage 4 | Add new distance to previous total |
| Stage 5 | Store updated total distance |

## Main Components

### 1. Pythagoras Computation

Calculates the new distance using the Pythagoras theorem.

### 2. Adder

Adds the new distance to the previously accumulated distance.

### 3. Register

Stores the accumulated distance between clock cycles.

### 4. Reset

Initializes the accumulated distance to zero.

## Example

| Cycle | Valid | New Distance | Total Distance |
|---|---:|---:|---:|
| 1 | 1 | 8 | 8 |
| 2 | 1 | 6 | 14 |
| 3 | 0 | – | 14 |
| 4 | 1 | 5 | 19 |

**Key Learning:** Sequential circuits can store previous results and update them whenever new valid data arrives.

---

# 5. Validity and the `when` Condition

## Introduction

Validity indicates whether the data flowing through a pipeline is meaningful.

The `when` condition is used in TL-Verilog to control when logic is active.

## Working

| Valid | Behaviour |
|---|---|
| 1 | Perform the computation |
| 0 | Do not treat the data as meaningful |

The platform can generate validity signals for simulation.

## Advantages

1. Identifies meaningful data.
2. Helps control pipeline operations.
3. Supports clock gating.
4. Makes debugging easier.
5. Avoids unnecessary processing of invalid data.

## Important Observation

In Makerchip, dotted connections in the circuit diagram can indicate validity-controlled logic.

---

# 6. Ahead-by-One Operator and Retain

## Ahead-by-One Operator

The lecture introduces the ahead-by-one operator to access a value from an adjacent pipeline position.

It is used to access the previous accumulated total required for the next calculation.

This is important because the accumulator needs the previous total and the newly calculated distance.

## Accumulation Formula

Total Distance = Previous Total Distance + CC

Where CC represents the newly calculated distance.

## Retain Keyword

The `retain` keyword holds the previously stored value when there is no valid update.

### Working

| Condition | Behaviour |
|---|---|
| Valid = 1 | Add new distance |
| Valid = 0 | Retain previous total |

## MUX Operation

A chained ternary expression implements a multiplexer.

The MUX selects between:

- New addition result.
- Previously retained value.

**Key Learning:** `retain` helps preserve state when no new valid data is available.

---

# 7. Pipelined Reset

## Introduction

Reset initializes the state of a sequential circuit.

Initially, the reset was directly connected to the accumulator.

The lecture then introduces a properly pipelined reset.

## Why Pipelined Reset?

A pipeline contains multiple stages. Reset must be aligned with the corresponding pipeline transactions.

## Benefits

1. Consistent reset handling across pipeline stages.
2. Proper initialization of state.
3. Correct association between reset and transactions.
4. Easier debugging and verification.

The reset signal travels through the pipeline along with the corresponding transaction.

---

# 8. Validity-Based Calculator

## Objective

Modify the calculator to use validity instead of explicitly assigning zero during every invalid cycle.

Previously, the output was assigned zero during invalid cycles.

The new implementation uses validity to identify meaningful results.

## Old Method vs New Method

| Previous Method | New Method |
|---|---|
| Assign zero during invalid cycles | Use validity |
| Output explicitly zeroed | Output can be don't-care |
| Unnecessary output assignment | Meaningful results are identified using valid |

## Valid OR Reset

The lecture introduces the concept:

Enable = Valid OR Reset

| Valid | Reset | Enable |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

This ensures that the logic is enabled during reset even if the normal input is invalid.

## Don't-Care Values

A don't-care value indicates that the output is not meaningful during an invalid cycle.

It is not necessary to explicitly assign zero to the output during every invalid cycle.

**Key Learning:** Validity controls meaningful operations, while reset ensures proper initialization.

---

# 9. Makerchip Reference Solutions and Visualization

## Reference Solutions

The instructor introduces reference solutions available through the course GitHub repository.

They help students understand the expected circuit implementation when they get stuck.

### Getting Help

1. Check the course repository for updates and issues.
2. Review previous labs.
3. Use reference solutions to understand the expected implementation.
4. Examine circuit diagrams and waveforms.

## Calculator Reference Solution

The lecture demonstrates opening the calculator reference solution using slide number 42.

The TL-Verilog source code is hidden, but the circuit diagram and waveform are available for reference.

## Viz Tab

The Viz tab provides a visual representation of calculator operations.

It allows users to step through operations and observe how values move through the calculator.

### Features

- Observe calculator operations.
- View intermediate results.
- Understand operation timing.
- Follow data movement.
- Debug calculator behaviour.

The instructor mentions that this visualization feature is still under development.

## Starting-Point Shell Code

The course also provides starting-point shell code with visualization support.

Students can insert their calculator implementation into the provided structure and observe its behaviour.

---

# 10. Underflow

Underflow occurs when a calculation produces a result outside the representable range of the selected number format.

The instructor warns that negative values may appear during simulation because the example calculator does not include underflow protection.

It is important to check whether the operation and input are valid before interpreting such values as errors.

---

# 11. Lab 5 – Calculator with Single-Value Memory

## Objective

Extend the existing calculator to support two additional operations:

1. MEM
2. RECALL

The memory stores one calculated value and allows the calculator to retrieve it for future operations.

## Step 1: Extend OP to 3 Bits

Previously, the calculator supported four operations using a 2-bit operation signal.

Now the operation signal is extended to 3 bits.

A 3-bit signal provides:

2³ = 8 possible operation combinations.

## Operation Encoding

| OP Code | Operation |
|:---:|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Multiplication |
| 011 | Division |
| 100 | Recall |
| 101 | Memory |

The remaining two combinations are unused in this example.

## Step 2: Implement Memory MUX

A memory register is implemented using a multiplexer and feedback path.

The memory supports three update conditions:

### A. Reset

When reset is activated:

Memory = 0

### B. MEM Operation

When the memory operation is selected:

Memory = Previous Calculator Output

The previously calculated output is captured and stored.

### C. Retain

When no memory update is required:

Memory = Previous Memory

The previous value is retained.

## Step 3: Implement Recall

Recall performs the opposite operation of MEM.

- MEM stores the calculator output.
- RECALL retrieves the stored memory value.

When RECALL is selected:

Calculator Output = Stored Memory Value

The recalled value can be used in another arithmetic operation.

## Step 4: Two-Cycle Feedback Loop

The instructor uses a two-cycle feedback loop to maintain consistency with the calculator's existing two-cycle cadence.

A stored value appears again two cycles later through the feedback path.

The instructor mentions that a one-cycle loop could also be used, but the two-cycle approach keeps the design consistent.

## Step 5: Recirculating MUX

The memory uses a recirculating MUX to select the next value.

| Condition | Memory Update |
|---|---|
| Reset | Store zero |
| MEM | Store previous output |
| Otherwise | Retain previous memory |

The feedback path allows memory to hold its previous value when no update is required.

## Functional Clock Gating

The lecture also introduces functional clock gating.

When a state update is not required, synthesis tools may optimize the implementation to avoid unnecessary register updates.

This can help reduce power consumption.

---

# 12. Calculator with Memory – Example

Consider the following example:

| Step | Operation | Result |
|---|---|---:|
| 1 | 10 + 5 | 15 |
| 2 | MEM | Stores 15 |
| 3 | 20 + 10 | 30 |
| 4 | RECALL | 15 |
| 5 | 15 × 2 | 30 |

This demonstrates that a previously stored value can be retrieved even after performing another calculation.

---

# 13. Simulation and Verification

The designs are verified using Makerchip simulation.

## Verification Procedure

1. Open the design in Makerchip.
2. Write or update the TL-Verilog source code.
3. Compile using `Ctrl + Enter`.
4. Check the circuit diagram.
5. Inspect the Nav-TLV view.
6. Check the LOG window for warnings and errors.
7. Run Verilator simulation.
8. Observe the waveform.
9. Verify the expected output values.

## Important Verification Points

- Correct pipeline operation.
- Correct validity behaviour.
- Proper reset functionality.
- Correct accumulation of distances.
- Correct memory storage.
- Correct recall operation.
- Proper retention of stored values.
- Correct pipeline timing.

---

# 14. Key Concepts Learned

| No. | Concept | Learning |
|---:|---|---|
| 1 | Clock Gating | Reducing unnecessary clock activity |
| 2 | Pipeline | Dividing computation into stages |
| 3 | Pythagoras Theorem | Calculating distance |
| 4 | Validity | Identifying meaningful data |
| 5 | `when` Condition | Controlling logic execution |
| 6 | Ahead-by-One | Accessing adjacent pipeline values |
| 7 | Retain | Holding previous state |
| 8 | MUX | Selecting between inputs |
| 9 | Reset | Initializing circuit state |
| 10 | Pipelined Reset | Aligning reset with pipeline transactions |
| 11 | Don't Care | Ignoring meaningless output values |
| 12 | Memory | Storing a calculated value |
| 13 | Recall | Retrieving a stored value |
| 14 | Functional Clock Gating | Avoiding unnecessary state updates |
| 15 | Verilator | Simulating and verifying designs |
| 16 | Waveform | Observing signal behaviour over time |

---

# 15. Conclusion

Through this training session, I learned how to develop and understand digital circuits using TL-Verilog and Makerchip.

Starting with a basic Pythagoras calculator, the design was extended into a distance accumulator using pipeline stages, validity, reset and state retention.

I also explored clock gating as a power optimization technique and learned how validity can control meaningful operations.

Finally, the calculator was extended with single-value memory and recall functionality using multiplexers, registers and feedback paths.

This session helped me understand the practical implementation of sequential logic, pipeline control, state management and simulation-based verification.

---

## Training Information

**Program:** RISC-V Design Program  
**Day:** 3  
**Topic:** Digital Logic with TL-Verilog and Makerchip  
**Lab:** Calculator with Single-Value Memory  
**Platform:** Makerchip IDE  
**Languages:** TL-Verilog and SystemVerilog  

**Learning Outcome:** Understanding pipeline design, validity-based control, clock gating, state retention, memory and recall operations in digital systems.
