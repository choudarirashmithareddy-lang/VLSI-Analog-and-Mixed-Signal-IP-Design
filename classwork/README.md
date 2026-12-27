# Makerchip – TL-Verilog Classwork

## Overview

This folder documents my hands-on classwork and practical exercises using **TL-Verilog** in the **Makerchip IDE**.

The exercises focus on understanding digital logic design, RTL concepts, signal assignments, operators, and waveform-based verification.

## Tools Used

- Makerchip IDE
- TL-Verilog
- SystemVerilog
- Waveform Viewer

## Topics Covered

### 1. Basic Logic Gates
- AND gate
- OR gate
- NOT gate
- NAND gate
- NOR gate
- XOR gate
- XNOR gate

### 2. Arithmetic Operations
- Binary addition
- Signal assignments
- Arithmetic expressions
- Input and output signals

### 3. Adders
- Half Adder
- Full Adder
- Sum and Carry generation

### 4. Multiplexers
- 2:1 Multiplexer
- Conditional operator
- Select signals
- Side Multiplexer

### 5. Constants and Operators
- Signal width declarations
- Binary and decimal constants
- Bitwise operators
- Logical operators
- Conditional expressions
## 6. Pipelined Addition Using TL-Verilog

### Objective
To implement a simple pipelined adder using TL-Verilog and understand the use of pipeline stages and valid signals.

### TL-Verilog Concepts
- Pipeline declaration using `|stage1`
- Stage-based execution using `@1` and `@2`
- Input signal assignment
- Valid signal declaration
- Conditional execution using `?$valid`
- Addition of two 8-bit inputs

### Code

```verilog
$reset = *reset;

|stage1
    @1
        $a[7:0] = 1;
        $b[7:0] = 2;
        $valid = 1;

    ?$valid
        @2
            $sum[8:0] = $a + $b;
```

### Waveform Observation

**Case 1: Valid = 0**
- Inputs A = 1 and B = 2.
- Valid signal is disabled.
- Addition is not executed.

**Case 2: Valid = 1**
- Inputs A = 1 and B = 2.
- Valid signal is enabled.
- Addition is executed.
- Output Sum = 3.


## Learning Outcomes

- Practiced writing basic TL-Verilog code.
- Understood combinational logic operations.
- Learned signal declaration and assignment.
- Explored arithmetic circuits and multiplexers.
- Observed signal behavior through waveforms.
- Gained practical exposure to RTL design using Makerchip.
- Understood how pipeline stages work in TL-Verilog and how valid signals control conditional execution of operations.

## Conclusion

This classwork provided hands-on experience with TL-Verilog and helped strengthen my understanding of digital logic design and RTL implementation.
