# Assignment 2: Student-ID-Based Pipelined Arithmetic Using TL-Verilog

## 1. Objective

To design and simulate a student-ID-based pipelined arithmetic circuit using TL-Verilog in Makerchip. The arithmetic operation, pipeline depth, and valid-control condition are determined using the assigned Student ID.

## 2. Student ID and Operand Derivation

Original Student ID: `2410449`

Five-digit Student ID used: `10449` (last five digits).

| Parameter | Calculation | Value |
|---|---|---:|
| A | 10 × 1 + 0 | 10 |
| B | Middle digit | 4 |
| C | 10 × 4 + 9 | 49 |
| D | 1 + 0 + 4 + 4 + 9 | 18 |

## 3. Assigned Arithmetic Operation

The last digit of the selected five-digit ID is 9.

According to the assignment rules, the assigned arithmetic operation is:

**Y = (A + B + C) × D**

Substituting the operand values:

Y = (10 + 4 + 49) × 18

Y = 63 × 18

**Expected Output: Y = 1134**

## 4. Pipeline Depth

The second-last digit is 4.

According to the assignment rules, digits 3, 4, and 5 require three pipeline stages.

**Required Pipeline Depth: 3 Stages**

## 5. Valid-Control Condition

The first digit of the selected five-digit ID is 1.

According to the assignment rules, digits 0, 1, and 2 require accepting input data every cycle.

**Valid-Control Condition: Accept input data every cycle.**

The valid signal propagates through all pipeline stages and indicates when the output is meaningful.

## 6. Pipeline Architecture

The arithmetic operation is divided into three pipeline stages.

### Stage 1: Addition

Calculate the sum of A, B, and C.

Sum = A + B + C

Sum = 10 + 4 + 49 = 63

### Stage 2: Multiplication

Multiply the intermediate sum by D.

Product = Sum × D

Product = 63 × 18 = 1134

### Stage 3: Output

Transfer the final product to the output.

Y = Product = 1134

## 7. Signal Widths

| Signal | Width |
|---|---:|
| A | 8 bits |
| B | 8 bits |
| C | 8 bits |
| D | 8 bits |
| Sum | 8 bits |
| Product | 16 bits |
| Y | 16 bits |

The selected widths are sufficient to represent the assigned operands and final arithmetic result.

## 8. TL-Verilog Implementation

The design is implemented using TL-Verilog in the Makerchip online platform.

The implementation includes:
- Input operand assignment.
- Three-stage pipeline architecture.
- Addition operation.
- Multiplication operation.
- Output generation.
- Valid signal propagation.

Source code: `student_id_10449.tlv`

## 9. Simulation and Waveform Results

The design was simulated using Makerchip.

The observed arithmetic values are:

| Signal | Expected Value |
|---|---:|
| A | 10 |
| B | 4 |
| C | 49 |
| D | 18 |
| Sum | 63 |
| Product | 1134 |
| Y | 1134 |

The output is considered meaningful only when `valid_out = 1`.

### Waveform Explanation

The waveform illustrates the propagation of arithmetic data and valid signals through the three pipeline stages.

- `valid_in` indicates input acceptance.
- `valid_s1` indicates valid data in the first pipeline stage.
- `valid_s2` indicates valid data in the second pipeline stage.
- `valid_out` indicates that the final output is meaningful.

After the pipeline fills, valid signals remain HIGH because input data is accepted every cycle.

## 10. Cycle-by-Cycle Pipeline Propagation

| Pipeline Stage | Operation | Result |
|---|---|---:|
| Input | Accept operands | 10, 4, 49, 18 |
| Stage 1 | A + B + C | 63 |
| Stage 2 | Sum × D | 1134 |
| Stage 3 | Output generation | 1134 |

The valid signal propagates along with the corresponding data to maintain correct data-valid alignment.

## 11. Pipeline Partitioning Justification

The arithmetic operation is divided into three stages to organize the computation into sequential pipeline steps.

1. The first stage performs addition.
2. The second stage performs multiplication.
3. The third stage provides the final output.

This partitioning separates the arithmetic operations and makes the data flow easier to understand and verify.

## 12. Conclusion

The student-ID-based pipelined arithmetic circuit was designed using TL-Verilog and simulated in Makerchip.

The assigned operation was:

**Y = (A + B + C) × D**

The design uses three pipeline stages and accepts input data every cycle.

The calculated output is 1134, matching the observed Makerchip simulation result.

**Assignment 2 successfully demonstrates student-ID-based arithmetic design, pipeline operation, and valid signal propagation using TL-Verilog.**
