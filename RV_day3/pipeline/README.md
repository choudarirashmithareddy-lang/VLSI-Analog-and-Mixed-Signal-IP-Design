# RISC-V Workshop – Day 3

## Pipelined Logic, TL-Verilog and Iterative Calculator

**Program:** Anurag Institute Chip Design Program – RISC-V
**Workshop:** RV Day 3 – Digital Logic with TL-Verilog and Makerchip
**Topic:** Pipelined Logic and Retiming

---

## 1. Introduction

This section covers pipelined logic using TL-Verilog and the Makerchip platform.

Pipelining is a digital design technique in which a complex computation is divided into multiple stages. Each stage performs a portion of the overall operation, and flip-flops separate consecutive stages.

The main objectives are:

- Understand pipeline architecture.
- Improve circuit performance and throughput.
- Understand timing abstraction in TL-Verilog.
- Observe pipeline behaviour using Makerchip waveforms.
- Implement feedback and retiming.
- Design an iterative calculator using multiple pipeline stages.

---

## 2. What is Pipelining?

Pipelining is a technique used to divide a large computation into smaller stages so that each stage can execute within a clock cycle.

### Why is pipelining required?

- Complex combinational logic may take too much time to execute in one clock cycle.
- Pipelining reduces the logic delay between consecutive flip-flops.
- It allows the circuit to operate at a higher clock frequency.
- It improves the throughput of the circuit.

### Example

Consider a computation requiring 30 ns.

Without pipelining:

- Total computation delay = 30 ns.
- Approximate maximum frequency = 33.33 MHz.

With three balanced stages:

- Each stage delay = 10 ns.
- Approximate maximum frequency = 100 MHz.

These are illustrative values that ignore register overhead and setup time.

### Important Terms

| Term            | Meaning                                        |
| --------------- | ---------------------------------------------- |
| Pipeline        | Dividing computation into stages               |
| Pipeline stage  | Individual portion of computation              |
| Flip-flop       | Stores intermediate data                       |
| Latency         | Time taken for one transaction                 |
| Throughput      | Number of transactions processed per unit time |
| Clock frequency | Number of clock cycles per second              |

**Important:** Pipelining improves throughput, but it does not necessarily reduce the latency of an individual transaction.

---

## 3. Pythagoras Theorem – Pipeline Example

The workshop introduces pipelining using Pythagoras' theorem.

Formula:

`c = sqrt(a² + b²)`

The hardware requires three operations:

1. Square `a` and `b`.
2. Add the squared values.
3. Calculate the square root.

### Without Pipelining

All operations are performed in one combinational logic path.

### With Pipelining

The computation is distributed across three stages.

| Stage   | Operation             |
| ------- | --------------------- |
| Stage 1 | Calculate a² and b²   |
| Stage 2 | Calculate a² + b²     |
| Stage 3 | Calculate square root |

Flip-flops are implied between consecutive pipeline stages.

---

## 4. Timing Abstraction in TL-Verilog

TL-Verilog provides timing abstraction, which separates the functionality of a circuit from the specific pipeline stage allocation.

Instead of manually describing every flip-flop, we define pipeline stages.

Example:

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
- `@1` – Pipeline Stage 1.
- `@2` – Pipeline Stage 2.
- `@3` – Pipeline Stage 3.
- `$` – Indicates a TL-Verilog pipeline signal.

When a signal passes from one stage to another, the required sequential storage is implied.

---

## 5. SystemVerilog vs TL-Verilog

| SystemVerilog                                | TL-Verilog                             |
| -------------------------------------------- | -------------------------------------- |
| Explicit register descriptions               | Pipeline stages are directly described |
| More manual pipeline management              | Simplified pipeline management         |
| Retiming can require significant RTL changes | Retiming is easier                     |
| More code in the illustrated implementation  | Reduced code complexity                |

The workshop slide demonstrates approximately 3.5x code reduction in its comparison.

### Advantages of TL-Verilog

- Less code.
- Easier readability.
- Reduced opportunities for coding mistakes.
- Simplified pipeline design.
- Easier retiming.

---

## 6. Retiming

Retiming is the process of changing the distribution of logic across pipeline stages without changing the intended computation.

For example:

Original computation:

`c = sqrt(a² + b²)`

The logic can be distributed across three or more pipeline stages.

The mathematical functionality remains the same.

### Why is retiming useful?

- Improves timing.
- Helps manage long signal paths.
- Supports physically distributed circuits.
- Makes pipeline modifications easier.

**Important:** Incorrect stage allocation can cause timing errors when a signal is consumed before it is available.

---

## 7. Pipeline Performance and Throughput

Pipelining also improves circuit performance.

The time required for computation between flip-flops determines the minimum clock period.

For a simplified design:

`Maximum Frequency = 1 / Minimum Clock Period`

A higher clock frequency allows more input transactions to be accepted per second.

### Latency vs Throughput

- Latency: Time required for one transaction to travel through the pipeline.
- Throughput: Number of transactions processed per unit time.

A pipeline can accept one new set of inputs at every rising clock edge, provided it is designed for one transaction per cycle.

---

## 8. Makerchip Platform

Makerchip is used to write, simulate and visualize TL-Verilog designs.

Three important features:

### 8.1 Code Editor

Used to write TL-Verilog code.

### 8.2 Waveform Viewer

Used to observe:

- Input signals.
- Output signals.
- Signal values.
- Clock-cycle behaviour.
- Pipeline timing.

### 8.3 Diagram Viewer

Used to understand:

- Logic connections.
- Pipeline stages.
- Implied flip-flops.
- Feedback paths.

### Hexadecimal Values in Waveforms

The waveform viewer may display signal values in hexadecimal.

| Hexadecimal | Decimal |
| ----------- | ------: |
| A           |      10 |
| B           |      11 |
| C           |      12 |
| D           |      13 |
| E           |      14 |
| F           |      15 |

### Pythagoras Example

Given:

- A = 9
- B = C (hexadecimal 12)

Calculation:

`C = sqrt(9² + 12²)`

`C = sqrt(81 + 144)`

`C = sqrt(225)`

`C = 15 = F (hexadecimal)`

The output appears two pipeline stages after the corresponding Stage 1 inputs in the three-stage implementation.

---

## 9. Understanding Pipeline Signal Timing

TL-Verilog represents pipeline signals with stage information.

Examples:

- `A @1` – Signal A in Stage 1.
- `C @3` – Signal C in Stage 3.

The two stage boundaries represent two clock-cycle delays.

It is important to compare signals belonging to the same transaction.

### SystemVerilog Relationship

In generated RTL, signals at different stages may appear as separate registers or intermediate signals.

For example:

- A squared in Stage 1.
- A squared in Stage 2.

The Stage 2 value is obtained through a flip-flop from the preceding stage.

---

## 10. Pipeline Feedback

Feedback is used when previous results are required for future computations.

Example: Fibonacci sequence.

`F(n) = F(n-1) + F(n-2)`

The circuit uses previously generated values to calculate the next value.

Pipeline feedback must account for the number of stage boundaries and corresponding clock-cycle delays.

The workshop also demonstrates references to signals multiple pipeline transactions ahead, such as a 12-stage relationship.

---

## 11. TL-Verilog Naming Conventions

TL-Verilog uses specific naming conventions for identifiers.

### Pipeline Signals

Pipeline signals generally start with `$` and use lowercase letters with underscores.

Examples:

```verilog
$aa
$bb
$cc
$aa_sq
$bb_sq
$pipe_signal
```

### Naming Styles

| Style                      | Example        | Usage                  |
| -------------------------- | -------------- | ---------------------- |
| Lowercase with underscores | `$pipe_signal` | Pipeline signals       |
| PascalCase                 | `PipeSignal`   | State signals          |
| Uppercase with underscores | `PIPE_SIGNAL`  | Other identifier style |

### Naming Rules

1. Pipeline signals start with `$`.
2. Use lowercase letters.
3. Use underscores to separate tokens.
4. Numbers can appear at the end of a token.
5. A number cannot be used as a standalone token or at the beginning of an identifier.

Example:

`$base64` – Valid naming style.

---

## 12. Fibonacci Sequence in a Pipeline

The Fibonacci circuit developed earlier is now placed inside a named pipeline.

The logic is explicitly placed in Stage 1.

The important difference is:

- Earlier, the pipeline was implicit.
- Now, the pipeline is explicitly declared.
- The logic is organized within a named pipeline stage.
- Flip-flops and timing relationships are represented through pipeline abstraction.

---

## 13. Lab Submission Procedure

The workshop provides instructions for submitting each Makerchip lab.

Follow these steps for every assignment.

### Step 1: Complete the Lab

Open the corresponding Makerchip sandbox and complete the assignment.

### Step 2: Copy the Sandbox URL

Copy the URL of the completed sandbox.

### Step 3: Submit the URL

Open the Google Form provided in the workshop repository and submit the URL for the corresponding lab.

### Step 4: Clone the Sandbox

After submitting the URL, clone the sandbox.

This is important because Makerchip automatically saves changes to the existing sandbox.

Continuing to edit an already submitted sandbox can modify the previous submission.

### Step 5: Bookmark the Sandbox

Bookmark every submitted sandbox in the browser.

This helps access previous assignments and correct mistakes if necessary.

### Step 6: Save Work Outside Makerchip

Workshop servers are temporary and will eventually be taken offline.

Save important code and completed assignments outside Makerchip.

### Submission Workflow

1. Complete Lab 1.
2. Copy Lab 1 URL.
3. Submit Lab 1 URL.
4. Clone the sandbox.
5. Complete Lab 2.
6. Submit Lab 2 URL.
7. Repeat the process for subsequent labs.

**Important:** Each lab submission should have a unique sandbox URL.

---

## 14. Lab – Pipeline Error Aggregation

### Objective

Combine multiple error conditions occurring at different pipeline stages into one final error indication.

### Problem Description

Consider a six-stage computation pipeline.

Different errors may occur during processing:

| Error             | Stage                             |
| ----------------- | --------------------------------- |
| Bad input         | Stage 1                           |
| Illegal operation | Stage 3                           |
| Overflow          | An intermediate computation stage |
| Divide by zero    | Stage 6                           |

The circuit must aggregate these conditions and generate a single error output in Stage 6.

### Boolean Logic

The four error conditions are combined using OR gates.

`Error = E1 OR E2 OR E3 OR E4`

### OR Gate Truth Table

| E1 | E2 | E3 | E4 | Error |
| -- | -- | -- | -- | ----- |
| 0  | 0  | 0  | 0  | 0     |
| 1  | 0  | 0  | 0  | 1     |
| 0  | 1  | 0  | 0  | 1     |
| 0  | 0  | 1  | 0  | 1     |
| 0  | 0  | 0  | 1  | 1     |
| 1  | 1  | 1  | 1  | 1     |

### Important Notes

- Blue circles in the assignment diagram represent OR gates.
- Red circles represent input signals.
- Input signals are assumed to exist.
- Makerchip may report warnings for unassigned consumer signals.
- Verify the output using the waveform viewer.

### Expected Result

If any error input becomes 1, the final error indication should become 1.

---

## 15. Lab – Calculator and Counter in a Pipeline

### Objective

Place the existing calculator and incrementer/counter into a named pipeline called `calc`.

### Initial Requirements

1. Create a pipeline named `calc`.
2. Place calculator logic in Stage 1.
3. Place the counter in Stage 1 of the same pipeline.
4. Simulate the design.
5. Verify calculator and counter outputs.

This exercise prepares the design for the two-cycle calculator implementation.

---

## 16. Lab – Two-Cycle Iterative Calculator

### Objective

Modify the existing calculator to perform one computation every two clock cycles.

### Original Calculator

The original calculator performs:

- Addition.
- Subtraction.
- Multiplication.
- Division.
- Multiplexer selection.

Initially, arithmetic operations and multiplexer selection are in the same pipeline stage.

### Modified Calculator Architecture

The computation is divided into two stages.

| Stage   | Operation               |
| ------- | ----------------------- |
| Stage 1 | Arithmetic calculations |
| Stage 2 | Multiplexer selection   |

### Step 1: Change Output Alignment

Change the output feedback to have a two-cycle latency.

The calculator is iterative, meaning the previous result is fed back to the next calculation.

### Step 2: Convert Counter into a One-Bit Counter

Use a single-bit counter that toggles continuously.

`0 → 1 → 0 → 1 → 0`

This counter identifies alternating computation and invalid cycles.

### Step 3: Generate Valid Signal

Use the counter to generate the valid signal.

The valid signal indicates whether the current computation cycle contains meaningful data.

### Step 4: Handle Reset and Invalid Cycles

When reset is active or the cycle is invalid, drive the output with zero.

Conceptually:

`Output = 0 when Reset OR NOT Valid`

Otherwise, select the computed result.

### Step 5: Move Multiplexer to Stage 2

Move the multiplexer from Stage 1 to Stage 2.

Final architecture:

- Stage 1: Arithmetic operations.
- Stage 2: Multiplexer selection.
- Output: Two-cycle feedback.

### Expected Waveform

| Clock Cycle | Valid | Activity       |
| ----------- | ----- | -------------- |
| 1           | 1     | Compute        |
| 2           | 0     | Invalid / idle |
| 3           | 1     | Compute        |
| 4           | 0     | Invalid / idle |
| 5           | 1     | Compute        |
| 6           | 0     | Invalid / idle |

The expected behaviour is one computation every two clock cycles.

### Verification Checklist

- [ ] Calculator placed in `calc` pipeline.
- [ ] Counter placed in the same pipeline.
- [ ] Arithmetic operations in Stage 1.
- [ ] Multiplexer in Stage 2.
- [ ] Output feedback has two-cycle latency.
- [ ] One-bit counter toggles between 0 and 1.
- [ ] Valid signal generated correctly.
- [ ] Reset and invalid conditions drive zero.
- [ ] Waveform shows alternate-cycle computation.

---

## 17. Important Viva Questions

**1. What is pipelining?**

Pipelining divides a complex computation into smaller stages to improve timing and throughput.

**2. What is timing abstraction?**

It separates circuit functionality from the specific pipeline stage allocation.

**3. What is retiming?**

Retiming changes the distribution of logic across pipeline stages without changing the intended computation.

**4. What is throughput?**

The number of transactions processed per unit time.

**5. What is latency?**

The time taken for one transaction to travel through the pipeline.

**6. What is the function of a flip-flop?**

It stores intermediate data between pipeline stages.

**7. What does `@1` indicate?**

It indicates pipeline Stage 1.

**8. What is pipeline feedback?**

Using previously generated or delayed signal values in future computations.

**9. Why do we use a one-bit counter?**

To generate an alternating control signal for valid and invalid computation cycles.

**10. What is the purpose of the valid signal?**

It identifies whether the current pipeline transaction contains meaningful data.

**11. Why is two-cycle feedback required in the iterative calculator?**

Because the calculator takes two clock cycles to complete one computation.

**12. What is error aggregation?**

Combining multiple error conditions into a single error indication using OR logic.

**13. What is the purpose of Makerchip's waveform viewer?**

To observe signal values and verify circuit behaviour over clock cycles.

---

## 18. Key Takeaways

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

## 19. Conclusion

This workshop introduced pipelined digital logic using TL-Verilog and Makerchip.

Starting with the Pythagoras theorem, the concepts were extended to pipeline performance, timing abstraction, retiming, waveform analysis, Fibonacci feedback, error aggregation and iterative calculator design.

The two-cycle calculator demonstrates how arithmetic operations can be distributed across pipeline stages while using feedback and a valid signal to control computation.

These concepts form an important foundation for designing efficient digital systems and understanding processor datapaths.

---

**Workshop:** Anurag Institute Chip Design Program – RISC-V
**Technology:** TL-Verilog, Makerchip, SystemVerilog
**Focus:** Digital Logic, Pipelining, Timing Abstraction and Sequential Design
