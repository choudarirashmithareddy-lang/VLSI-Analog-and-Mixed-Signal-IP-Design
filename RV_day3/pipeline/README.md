## TL-Verilog, Pipelining and Iterative Calculator Design

---

## 1. Introduction

The RISC-V workshop focuses on digital design using TL-Verilog and the Makerchip platform.

The session introduces pipeline architecture, timing abstraction, retiming, pipeline feedback and iterative calculator design.

The main objective is to understand how complex digital operations can be divided into multiple pipeline stages to improve timing and circuit performance.

### Topics Covered
- TL-Verilog naming conventions
- Pipelining and pipeline stages
- Pythagoras theorem implementation
- Timing abstraction
- Retiming
- Fibonacci sequence in a pipeline
- Pipeline error aggregation
- Calculator and counter in a pipeline
- Two-cycle iterative calculator
- Valid signal generation
- Waveform analysis using Makerchip

---

## 2. Introduction to Pipelining

Pipelining is a digital design technique in which a complex computation is divided into smaller stages.

Each stage performs a specific operation, and pipeline registers separate consecutive stages.

### Why is Pipelining Required?

- Reduces combinational logic delay per stage.
- Supports higher clock frequencies.
- Improves circuit throughput.
- Organizes complex operations into manageable stages.

### Important Pipeline Terms

| Term | Description |
|---|---|
| Pipeline | Dividing computation into multiple stages |
| Pipeline Stage | Individual part of a computation |
| Flip-Flop | Stores intermediate data |
| Latency | Time taken for one transaction to complete |
| Throughput | Number of transactions processed per unit time |
| Clock Frequency | Number of clock cycles per second |

**Important:** Pipelining improves throughput, but it does not necessarily reduce the latency of an individual transaction.

---

## 3. Pythagoras Theorem – Pipeline Example

The workshop demonstrates pipelining using the Pythagoras theorem.

### Formula

\[
c = \sqrt{a^2+b^2}
\]

The computation requires three main operations:

1. Calculate the squares of a and b.
2. Add the squared values.
3. Calculate the square root.

### Pipeline Implementation

| Pipeline Stage | Operation |
|---|---|
| Stage 1 | Calculate a² and b² |
| Stage 2 | Add a² and b² |
| Stage 3 | Calculate square root |

### TL-Verilog Example

```verilog
|calc
   @1
      $aa_sq = $aa * $aa;
      $bb_sq = $bb * $bb;

   @2
      $cc_sq = $aa_sq + $bb_sq;

   @3
      $cc = sqrt($cc_sq);
```

### Explanation

- `|calc` – Defines a pipeline named calc.
- `@1` – Represents pipeline Stage 1.
- `@2` – Represents pipeline Stage 2.
- `@3` – Represents pipeline Stage 3.
- `$` – Indicates a pipeline signal.

TL-Verilog automatically handles the required sequential storage between pipeline stages.

---

## 4. Timing Abstraction in TL-Verilog

Timing abstraction separates circuit functionality from the specific pipeline stage allocation.

Instead of manually describing every flip-flop, the designer specifies the pipeline stages.

### Advantages

- Simplifies RTL coding.
- Reduces code complexity.
- Improves readability.
- Makes pipeline modifications easier.
- Supports easier retiming.

---

## 5. SystemVerilog vs TL-Verilog

| SystemVerilog | TL-Verilog |
|---|---|
| Explicit register descriptions | Pipeline stages are directly described |
| More manual pipeline management | Simplified pipeline management |
| Retiming can require significant RTL changes | Retiming is easier |
| More code in the illustrated implementation | Reduced code complexity |

---

## 6. Retiming

Retiming is the process of changing the distribution of logic across pipeline stages without changing the intended computation.

### Why is Retiming Useful?

- Improves timing performance.
- Helps manage long signal paths.
- Supports higher clock frequencies.
- Makes pipeline modifications easier.

---

## 7. Pipeline Performance

The maximum operating frequency depends on the minimum clock period.

\[
F_{\max}=\frac{1}{T_{\min}}
\]

### Latency vs Throughput

**Latency:** Time required for one transaction to travel through the pipeline.

**Throughput:** Number of transactions processed per unit time.

A properly designed pipeline can accept new input data every clock cycle.

---

## 8. Makerchip Platform

Makerchip is used to write, simulate and visualize TL-Verilog designs.

### Important Features

**1. Code Editor**
- Used to write TL-Verilog code.
- Allows modification of pipeline stages.

**2. Waveform Viewer**
- Displays input and output signals.
- Shows signal values.
- Helps observe clock-cycle behaviour.
- Helps verify pipeline timing.

**3. Diagram Viewer**
- Displays logic connections.
- Shows pipeline stages.
- Helps understand implied flip-flops and feedback paths.

### Hexadecimal Representation

| Hexadecimal | Decimal |
|---|---:|
| A | 10 |
| B | 11 |
| C | 12 |
| D | 13 |
| E | 14 |
| F | 15 |

### Pythagoras Example

Given:

- A = 9
- B = 12

\[
c=\sqrt{9^2+12^2}
\]

\[
c=\sqrt{81+144}
\]

\[
c=\sqrt{225}=15
\]

The hexadecimal representation of 15 is F.

---

## 9. Pipeline Feedback

Feedback is used when previous results are required for future computations.

### Fibonacci Sequence

The Fibonacci sequence is:

\[
0,1,1,2,3,5,8,13,21,\ldots
\]

Mathematical relationship:

\[
F(n)=F(n-1)+F(n-2)
\]

The circuit uses previous values to calculate the next value.

Pipeline feedback must account for the number of pipeline stages and corresponding clock-cycle delays.

---

## 10. TL-Verilog Naming Conventions

TL-Verilog follows specific naming conventions for identifiers.

### Pipeline Signal Naming Rules

1. Pipeline signals start with `$`.
2. Use lowercase letters.
3. Use underscores to separate words.
4. Numbers can appear at the end of a token.
5. A number cannot be used as a standalone token or at the beginning of an identifier.

### Examples

```verilog
$aa
$bb
$cc
$aa_sq
$bb_sq
$pipe_signal
$base64
```

### Naming Styles

| Naming Style | Example | Usage |
|---|---|---|
| Lowercase with underscores | `$pipe_signal` | Pipeline signals |
| PascalCase | `PipeSignal` | State signals |
| Uppercase with underscores | `PIPE_SIGNAL` | Another identifier style |

---

## 11. Fibonacci Sequence in a Pipeline

The Fibonacci circuit developed earlier is placed inside an explicitly declared pipeline.

### Main Concepts

- Previously, the pipeline was implicit.
- Now, a named pipeline is declared.
- The logic is placed in Stage 1.
- Pipeline timing relationships are represented through the TL-Verilog abstraction.

---

## 12. Lab Submission Procedure

The instructor explains the following procedure for every Makerchip lab.

### Step 1: Complete the Lab

Open the corresponding Makerchip sandbox and complete the assignment.

### Step 2: Copy the Sandbox URL

Copy the URL of your completed Makerchip sandbox.

### Step 3: Submit the URL

Open the Google Form provided in the workshop repository and submit the corresponding sandbox URL.

### Step 4: Clone the Sandbox

After submitting the URL, clone the sandbox.

**Why is cloning important?**

Makerchip automatically saves changes to the existing sandbox. If you continue editing the same sandbox, your previous submission may also change.

### Step 5: Bookmark the Sandbox

Bookmark every submitted sandbox to access previous assignments easily.

### Step 6: Save Work Outside Makerchip

Workshop servers are temporary. Save important code and completed assignments outside Makerchip.

### Submission Workflow

1. Complete Lab 1.
2. Copy Lab 1 URL.
3. Submit the URL.
4. Clone the sandbox.
5. Complete Lab 2 in the new sandbox.
6. Submit the new URL.
7. Repeat for subsequent assignments.

**Important:** Every lab should have its own unique Makerchip sandbox URL.

---

## 13. Lab – Pipeline Error Aggregation

### Objective

Combine multiple error conditions occurring at different pipeline stages into one final error indication.

### Problem Description

Consider a six-stage computation pipeline.

Different errors can occur during processing.

| Error Condition | Pipeline Stage |
|---|---|
| Bad Input | Stage 1 |
| Illegal Operation | Stage 3 |
| Overflow | Intermediate computation stage |
| Divide by Zero | Stage 6 |

The objective is to combine these error conditions and generate a single error output in Stage 6.

### Boolean Expression

\[
Error=E_1 \ OR \ E_2 \ OR \ E_3 \ OR \ E_4
\]

### OR Gate Truth Table

| E1 | E2 | E3 | E4 | Error |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 |
| 0 | 1 | 0 | 0 | 1 |
| 0 | 0 | 1 | 0 | 1 |
| 0 | 0 | 0 | 1 | 1 |
| 1 | 1 | 1 | 1 | 1 |

### Important Notes

- Blue circles in the assignment diagram represent OR gates to implement.
- Red circles represent input signals that are assumed to exist.
- Input signals do not need to be implemented.
- Makerchip may display warnings for unassigned consumer signals.
- Verify the final error output using the waveform viewer.

### Expected Result

If any one of the error inputs becomes 1, the final error indication should become 1.

---

## 14. Lab – Calculator and Counter in a Pipeline

### Objective

Place the existing calculator and incrementer/counter into a named pipeline called `calc`.

### Initial Requirements

1. Create a pipeline named `calc`.
2. Place calculator logic in Stage 1.
3. Place the counter in Stage 1 of the same pipeline.
4. Simulate the design.
5. Verify calculator and counter outputs.

This exercise prepares the calculator for a two-cycle pipeline implementation.

---

## 15. Lab – Two-Cycle Iterative Calculator

### Objective

Modify the existing calculator to perform one computation every two clock cycles.

### Original Calculator Operations

- Addition
- Subtraction
- Multiplication
- Division
- Multiplexer selection

Initially, arithmetic operations and multiplexer selection are performed in the same stage.

### Modified Calculator Architecture

| Pipeline Stage | Operation |
|---|---|
| Stage 1 | Arithmetic calculations |
| Stage 2 | Multiplexer selection |

### Step 1: Change Output Alignment

Change the output feedback to have a two-cycle latency.

The calculator is iterative, meaning the previous result is fed back as the input for the next calculation.

### Step 2: Convert Counter into a One-Bit Counter

Use a single-bit counter that toggles continuously.

```text
0 → 1 → 0 → 1 → 0 → 1
```

This counter identifies alternating computation and invalid cycles.

### Step 3: Generate Valid Signal

Use the counter to generate a valid signal.

The valid signal indicates whether the current cycle contains meaningful computation data.

### Step 4: Handle Reset and Invalid Cycles

When reset is active or the cycle is invalid, drive the output with zero.

Conceptually:

```text
Output = 0 when Reset OR NOT Valid
Otherwise, select the computed result.
```

### Step 5: Move Multiplexer to Stage 2

Move the multiplexer from Stage 1 to Stage 2.

### Final Architecture

**Stage 1**
- Addition
- Subtraction
- Multiplication
- Division

**Stage 2**
- Multiplexer selection
- Output generation

**Feedback**
- Two-cycle latency

---

## 16. Expected Waveform Behaviour

After implementing the two-cycle calculator, verify the output using the Makerchip waveform viewer.

| Clock Cycle | Valid | Activity |
|---|---:|---|
| 1 | 1 | Compute |
| 2 | 0 | Invalid / Idle |
| 3 | 1 | Compute |
| 4 | 0 | Invalid / Idle |
| 5 | 1 | Compute |
| 6 | 0 | Invalid / Idle |

---

## 17. Key Takeaways

- Pipelining divides large computations into smaller stages.
- Pipelining can improve clock frequency and throughput.
- TL-Verilog provides timing abstraction.
- Pipeline stages imply the required sequential storage.
- Retiming makes pipeline-stage changes easier.
- Makerchip provides code, waveform and diagram views.
- Correct signal alignment is essential.
- Feedback must account for pipeline latency.
- A valid signal identifies meaningful computation cycles.
- Every lab submission should have a unique Makerchip sandbox URL.
- Important work should be saved outside temporary workshop servers.

---

## 18. Conclusion

The RISC-V workshop introduced pipelined digital logic using TL-Verilog and Makerchip.

Starting with the Pythagoras theorem, the session covered pipeline performance, timing abstraction, retiming, Fibonacci feedback, error aggregation and iterative calculator design.

The two-cycle calculator demonstrates how arithmetic operations can be distributed across pipeline stages while using feedback and a valid signal to control computation.

These concepts provide an important foundation for understanding digital design, sequential circuits and processor datapaths.

---

## Tools and Technologies

- TL-Verilog
- Makerchip
- SystemVerilog
- Digital Logic Design
- Pipeline Architecture
- Waveform Simulation

---
