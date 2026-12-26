# Assignment 2: Student-ID-Based Pipelined Arithmetic Using TL-Verilog

## 1. Aim

To design and simulate a student-ID-based pipelined arithmetic circuit using TL-Verilog in Makerchip. The arithmetic operation, pipeline depth, and valid-control condition are determined using the assigned Student ID.

## 2. Student ID

Original Student ID: **2410449**

Five-digit Student ID used: **10449** (last five digits).

## 3. Operand Calculation

For the selected five-digit ID, 10449:

| Parameter | Calculation | Value |
|---|---|---:|
| A | 10 × 1 + 0 | 10 |
| B | Middle digit | 4 |
| C | 10 × 4 + 9 | 49 |
| D | 1 + 0 + 4 + 4 + 9 | 18 |

Therefore:

- A = 10
- B = 4
- C = 49
- D = 18

## 4. Assigned Arithmetic Operation

The last digit of the selected ID is 9.

According to the assignment rules, the assigned operation is:

**Y = (A + B + C) × D**

Substituting the operands:

Y = (10 + 4 + 49) × 18

Y = 63 × 18

**Expected output = 1134**

## 5. Pipeline Depth

The second-last digit is 4.

According to the assignment rules, digits 3, 4, and 5 require three pipeline stages.

**Required pipeline depth: Three stages.**

## 6. Valid-Control Condition

The first digit of the selected ID is 1.

According to the assignment rules, digits 0, 1, and 2 require accepting input data every cycle.

**Valid-control condition: Accept input data every cycle.**

The valid signal propagates through the pipeline stages and indicates when the output is meaningful.

## 7. Pipeline Architecture

The arithmetic operation is divided into three stages.

### Stage 1: Addition

Sum = A + B + C

Sum = 10 + 4 + 49

Sum = 63

### Stage 2: Multiplication

Product = Sum × D

Product = 63 × 18

Product = 1134

### Stage 3: Output

Y = Product

Y = 1134

## 8. Signal Width Selection

| Signal | Width |
|---|---:|
| A | 8 bits |
| B | 8 bits |
| C | 8 bits |
| D | 8 bits |
| Sum | 8 bits |
| Product | 16 bits |
| Y | 16 bits |

These widths are sufficient to represent all assigned operand values and the final result without overflow.

## 9. TL-Verilog Implementation

The circuit is implemented using TL-Verilog in Makerchip.

The implementation contains:
- Input operand assignment.
- Three-stage pipeline.
- Addition operation.
- Multiplication operation.
- Output generation.
- Valid signal propagation.

The source code is provided separately in `student_id_10449.tlv`.

## 10. Simulation Results

The design was simulated using the Makerchip platform.

| Signal | Expected value |
|---|---:|
| A | 10 |
| B | 4 |
| C | 49 |
| D | 18 |
| Sum | 63 |
| Product | 1134 |
| Y | 1134 |

The hexadecimal representation of the final output is:

Y = 0x046E

The output is considered meaningful only when `valid_out = 1`.

## 11. Cycle-by-Cycle Propagation

The input operands are accepted every cycle.

The data passes through the three pipeline stages:

| Stage | Operation | Result |
|---|---|---:|
| Input | Accept operands | 10, 4, 49, 18 |
| Stage 1 | A + B + C | 63 |
| Stage 2 | Sum × D | 1134 |
| Stage 3 | Output generation | 1134 |

The valid signal propagates alongside the corresponding data to maintain correct data-valid alignment.

## 12. Waveform Explanation

The Makerchip waveform is used to observe the input operands, intermediate arithmetic results, final output, and valid signals.

- `valid_in` indicates input acceptance.
- `valid_s1` indicates valid data in the first pipeline stage.
- `valid_s2` indicates valid data in the second pipeline stage.
- `valid_out` indicates that the final output is meaningful.

After the pipeline fills, the valid signals remain HIGH because the input is accepted every cycle.

## 13. Pipeline Partitioning Justification

The arithmetic expression is divided into three pipeline stages.

1. Stage 1 performs the addition of A, B, and C.
2. Stage 2 multiplies the intermediate sum by D.
3. Stage 3 transfers the final result to the output.

This partitioning separates the arithmetic operations into sequential stages and makes the data flow easier to understand and verify.

## 14. Conclusion

The student-ID-based pipelined arithmetic circuit was designed using TL-Verilog and simulated in Makerchip.

The assigned operation was:

**Y = (A + B + C) × D**

The design uses three pipeline stages and accepts input data every cycle.

The expected arithmetic result is 1134, which matches the observed simulation result.

Thus, the assignment demonstrates student-ID-based arithmetic design, pipeline operation, and valid signal propagation using TL-Verilog.

The design uses three pipeline stages and accepts input data every cycle.

The calculated output is 1134, matching the observed Makerchip simulation result.

**Assignment 2 successfully demonstrates student-ID-based arithmetic design, pipeline operation, and valid signal propagation using TL-Verilog.**
