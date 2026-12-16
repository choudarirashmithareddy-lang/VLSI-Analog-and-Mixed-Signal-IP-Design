# RISC-V Day 2 – Introduction to ABI and Basic Verification Flow

## Overview

This module introduces the RISC-V Application Binary Interface (ABI), register organization, memory allocation, instruction formats, and function calls using C and Assembly language.

The practical work focuses on implementing a C program that calls a RISC-V Assembly function to calculate the sum of numbers from 1 to 9.

## Topics Covered

### Application Binary Interface (ABI)

1. Introduction to Application Binary Interface.
2. Memory Allocation for Double Words.
3. Load, Add and Store Instructions with Examples.
4. Concluding 32 Registers and Their Respective ABI Names.

### Lab Work Using ABI Function Calls

1. Study New Algorithm for Sum 1 to N Using ASM.
2. Review ASM Function Call.
3. Simulate New C Program With Function Call.

### Basic Verification Flow Using Icarus Verilog

1. Lab to Run C-Program on RISC-V CPU.

---

# INTRODUCTION TO APPLICATION BINARY INTERFACE (ABI)

## 1. What is an Interface?

An interface is a way through which two different components communicate with each other.

For example, consider a building.

- The appearance and functionality of the building are visible to users.
- Internal implementation details such as plumbing, bricks and construction methods are hidden from users.

Similarly, in a computer system, users interact with the computer through its appearance and functionality without needing to understand every internal hardware implementation detail.

## 2. Software Interfaces in a Computer System

An application program communicates with different software and hardware layers.

The important interfaces include:

### Application Programming Interface (API)

API stands for Application Programming Interface.

It provides an interface for application programmers to use standard libraries and software functions.

Examples:

- C standard libraries.
- C++ libraries.
- Java Class Libraries.

For example, in C:

```c
#include <stdio.h>
```

The standard input/output library provides functions such as `printf()` and `scanf()`.

### Application Binary Interface (ABI)

ABI stands for Application Binary Interface.

It defines how application programs communicate with the lower-level software and processor.

ABI specifies:

- Function calling conventions.
- Register usage.
- Argument passing.
- Return values.
- Stack organization.
- Binary-level communication conventions.

### Instruction Set Architecture (ISA)

ISA stands for Instruction Set Architecture.

It defines the instructions supported by a processor.

Examples:

- RISC-V
- ARM
- x86
- MIPS

ISA acts as an interface between software and processor hardware.

### Register Transfer Level (RTL)

RTL describes the hardware implementation of the processor.

For example, RISC-V processor RTL implements the functionality defined by the RISC-V ISA.

The RTL design can then go through physical design stages to generate the final chip layout.

## 3. Application Binary Interface and System Calls

An application program can access operating-system services through system calls.

The ABI defines the conventions used for this interaction, including how system-call arguments and results are communicated.

In RISC-V, registers are used to pass function arguments and communicate results according to the calling convention.

Important distinction:

- API defines interfaces used by application programmers.
- ABI defines binary-level conventions between software components.
- ISA defines the instructions supported by the processor.

---

# RISC-V REGISTER ORGANIZATION

## 4. Understanding RISC-V Registers

RISC-V provides 32 general-purpose integer registers.

They are named:

```text
x0 to x31
```

For RV64 architecture:

- Number of integer registers = 32.
- Width of each register = 64 bits.
- Register width is defined by XLEN.

### XLEN

XLEN represents the width of the integer registers.

| Architecture | XLEN | Register Width |
|---|---:|---:|
| RV32 | 32 | 32 bits |
| RV64 | 64 | 64 bits |

Five bits are required to identify 32 registers.

```text
2^5 = 32
```

Therefore, the register numbers are represented using five bits.

## 5. Why Are There Only 32 Registers?

RISC-V uses five-bit register identifiers in its standard integer instruction formats.

Five bits can represent 32 different combinations.

```text
00000 = 0
00001 = 1
00010 = 2
...
11111 = 31
```

Therefore, the integer registers are numbered from x0 to x31.

---

# MEMORY ALLOCATION FOR DOUBLE WORDS

## 6. Understanding 64-Bit Data

A doubleword contains 64 bits.

Since:

```text
1 byte = 8 bits
64 bits = 8 bytes
```

One doubleword occupies eight consecutive memory addresses.

For example:

| Memory Address | Contents |
|---|---|
| M[0] | Byte 0 |
| M[1] | Byte 1 |
| M[2] | Byte 2 |
| M[3] | Byte 3 |
| M[4] | Byte 4 |
| M[5] | Byte 5 |
| M[6] | Byte 6 |
| M[7] | Byte 7 |

The next doubleword starts at M[8].

The third doubleword starts at M[16].

Therefore, consecutive doubleword locations are separated by eight bytes.

## 7. Little Endian Memory Organization

RISC-V systems commonly use little-endian memory organization.

In little-endian format, the least significant byte is stored at the lowest memory address.

Example:

```text
64-bit value = 0x1122334455667788
```

Memory organization:

| Memory Address | Stored Byte |
|---|---|
| 0 | 88 |
| 1 | 77 |
| 2 | 66 |
| 3 | 55 |
| 4 | 44 |
| 5 | 33 |
| 6 | 22 |
| 7 | 11 |

The least significant byte is stored first.

### Big Endian Memory Organization

In big-endian format, the most significant byte is stored at the lowest memory address.

For the same value:

| Memory Address | Stored Byte |
|---|---|
| 0 | 11 |
| 1 | 22 |
| 2 | 33 |
| 3 | 44 |
| 4 | 55 |
| 5 | 66 |
| 6 | 77 |
| 7 | 88 |

### Difference Between Little Endian and Big Endian

| Little Endian | Big Endian |
|---|---|
| Least significant byte at lowest address | Most significant byte at lowest address |
| Stores bytes in reverse significance order | Stores bytes in significance order |

---

# LOAD, ADD AND STORE INSTRUCTIONS

## 8. Load Doubleword (LD)

The LD instruction loads a 64-bit doubleword from memory into a destination register.

Syntax:

```asm
ld rd, offset(rs1)
```

Example:

```asm
ld x8, 16(x23)
```

Explanation:

- `ld` – Load doubleword.
- `x8` – Destination register.
- `16` – Offset in bytes.
- `x23` – Base address register.

If x23 contains zero:

```text
Base Address = 0
Offset = 16

Effective Address = 0 + 16 = 16
```

The 64-bit data at memory address 16 is loaded into x8.

## 9. Add Instruction

The ADD instruction performs addition using two registers.

Syntax:

```asm
add rd, rs1, rs2
```

Example:

```asm
add x8, x24, x8
```

Meaning:

```text
x8 = x24 + x8
```

The result is stored in the destination register x8.

## 10. Store Doubleword (SD)

The SD instruction stores a 64-bit doubleword from a register into memory.

Syntax:

```asm
sd rs2, offset(rs1)
```

Example:

```asm
sd x8, 8(x23)
```

Explanation:

- `sd` – Store doubleword.
- `x8` – Source register.
- `8` – Memory offset.
- `x23` – Base address register.

The effective memory address is:

```text
Contents of x23 + 8
```

## 11. Combined Load, Add and Store Example

```asm
ld  x8, 16(x23)
add x8, x24, x8
sd  x8, 8(x23)
```

Execution:

1. Load data from memory into x8.
2. Add the contents of x24 and x8.
3. Store the result into memory.

This demonstrates the RISC-V load-store architecture.

---

# RISC-V INSTRUCTION FORMATS

## 12. Instruction Size

The standard RISC-V base integer instructions generally use 32-bit instruction encoding.

Even though RV64 uses 64-bit registers, the standard RV64I instructions are generally 32 bits long.

RISC-V instructions are classified according to the arrangement of their instruction bits.

## 13. R-Type Instructions

R-Type instructions perform register-to-register operations.

Example:

```asm
add x8, x24, x8
```

R-Type instruction fields:

| Field | Number of Bits |
|---|---:|
| funct7 | 7 |
| rs2 | 5 |
| rs1 | 5 |
| funct3 | 3 |
| rd | 5 |
| opcode | 7 |
| Total | 32 |

## 14. I-Type Instructions

I-Type instructions use an immediate value.

Examples:

```asm
addi x8, x8, 1
```

```asm
ld x8, 16(x23)
```

I-Type instruction fields:

| Field | Number of Bits |
|---|---:|
| Immediate | 12 |
| rs1 | 5 |
| funct3 | 3 |
| rd | 5 |
| opcode | 7 |
| Total | 32 |

## 15. S-Type Instructions

S-Type instructions are used for storing data into memory.

Example:

```asm
sd x8, 8(x23)
```

S-Type instruction fields:

| Field | Number of Bits |
|---|---:|
| Immediate[11:5] | 7 |
| rs2 | 5 |
| rs1 | 5 |
| funct3 | 3 |
| Immediate[4:0] | 5 |
| opcode | 7 |
| Total | 32 |

## 16. B-Type Instructions

B-Type instructions are used for conditional branching.

Example:

```asm
blt a3, a2, loop
```

This instruction branches to the loop label if a3 is less than a2.

## 17. Instruction Format Summary

| Instruction | Format | Purpose |
|---|---|---|
| ADD | R-Type | Register addition |
| ADDI | I-Type | Addition with immediate |
| LD | I-Type | Load doubleword |
| SD | S-Type | Store doubleword |
| BLT | B-Type | Branch if less than |

---

# PART 6: ABI REGISTER NAMES

## 18. RISC-V ABI Register Table

RISC-V provides standard ABI names for all 32 integer registers.

| Register | ABI Name | Purpose |
|---|---|---|
| x0 | zero | Constant zero |
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x3 | gp | Global pointer |
| x4 | tp | Thread pointer |
| x5 | t0 | Temporary register |
| x6 | t1 | Temporary register |
| x7 | t2 | Temporary register |
| x8 | s0/fp | Saved register / Frame pointer |
| x9 | s1 | Saved register |
| x10 | a0 | Argument register / Return value |
| x11 | a1 | Argument register / Return value |
| x12 | a2 | Argument register |
| x13 | a3 | Argument register |
| x14 | a4 | Argument register |
| x15 | a5 | Argument register |
| x16 | a6 | Argument register |
| x17 | a7 | Argument register |
| x18 | s2 | Saved register |
| x19 | s3 | Saved register |
| x20 | s4 | Saved register |
| x21 | s5 | Saved register |
| x22 | s6 | Saved register |
| x23 | s7 | Saved register |
| x24 | s8 | Saved register |
| x25 | s9 | Saved register |
| x26 | s10 | Saved register |
| x27 | s11 | Saved register |
| x28 | t3 | Temporary register |
| x29 | t4 | Temporary register |
| x30 | t5 | Temporary register |
| x31 | t6 | Temporary register |

## 19. Important ABI Register Groups

### Argument Registers

```text
a0, a1, a2, a3, a4, a5, a6, a7
```

These registers are used to pass function arguments.

### Return Value Registers

```text
a0, a1
```

These registers are used to return function values.

### Temporary Registers

```text
t0, t1, t2, t3, t4, t5, t6
```

These registers are used for temporary calculations.

They are caller-saved.

### Saved Registers

```text
s0, s1, s2, s3, s4, s5,
s6, s7, s8, s9, s10, s11
```

These registers must be preserved across function calls.

### Stack Pointer

```text
sp = x2
```

Used to manage the program stack.

### Return Address

```text
ra = x1
```

Stores the return address of a function call.

---

# ABI FUNCTION CALLS

## 20. Understanding Function Calls

A C program can call an Assembly function using ABI conventions.

The calling convention specifies how arguments are passed and how results are returned.

Example:

```c
int result = load(1, 10);
```

The arguments are passed as:

```text
a0 = 1
a1 = 10
```

The Assembly function performs the calculation.

The final result is returned through:

```text
a0 = result
```

The C program receives the result.

## 21. Function Call Execution Flow

```text
        MAIN C PROGRAM
              |
              |
       Pass Arguments
          a0, a1
              |
              v
       ASSEMBLY FUNCTION
              |
              |
        Perform Calculation
              |
              v
        Store Result in a0
              |
              |
            Return
              |
              v
        MAIN C PROGRAM
              |
              |
         Print Result
```

---

# LAB WORK USING ABI FUNCTION CALLS

## 22. Study New Algorithm for Sum 1 to N Using ASM

### Aim

To understand the algorithm for calculating the sum of numbers using RISC-V Assembly language and ABI registers.

### Problem Statement

Calculate the sum of integers from 1 to 9.

Mathematical expression:

```text
1 + 2 + 3 + 4 + 5 + 6 + 7 + 8 + 9 = 45
```

### Algorithm

1. Initialize the sum register with zero.
2. Initialize the counter register with zero.
3. Pass the ending limit through an argument register.
4. Add the counter value to the sum.
5. Increment the counter by one.
6. Check whether the counter is less than the ending limit.
7. If the condition is true, repeat the loop.
8. If the condition is false, exit the loop.
9. Store the final result in a0.
10. Return the result to the main program.

---

## 23.Review ASM Function Call

The C program calls an Assembly function.

The function arguments are passed through ABI registers.

For the example:

```c
load(1, 10);
```

Register values:

```text
a0 = 1
a1 = 10
```

The Assembly function uses these values to calculate the sum.

After calculation:

```text
a0 = 45
```

The result is returned to the C program.

Important instructions used:

| Instruction | Purpose |
|---|---|
| ADD | Addition |
| ADDI | Addition with immediate |
| BLT | Branch if less than |
| RET | Return from function |
| MV | Move register value |
| J | Jump to label |

---

# PART 9: PRACTICAL IMPLEMENTATION

## 24. Create the C Program – sum1ton.c

Create a file named:

```text
sum1ton.c
```

Program:

```c
#include <stdio.h>

extern int load(int x, int y);

int main()
{
    int result = 0;
    int count = 9;

    result = load(1, count + 1);

    printf("Sum of numbers from 1 to %d is %d\n",
           count, result);

    return 0;
}
```

### Explanation

- `#include <stdio.h>` includes the standard input/output library.
- `extern int load(int x, int y);` declares the external Assembly function.
- `result` stores the returned result.
- `count = 9` specifies the upper limit.
- `load(1, count + 1)` calls the Assembly function with arguments 1 and 10.
- `printf()` displays the final result.

The function receives:

```text
a0 = 1
a1 = 10
```

---

## 25. Create the Assembly Program – load.s

Create another file named:

```text
load.s
```

Assembly program:

```asm
.section .text
.global load
.type load, @function

load:
    add  a4, a0, zero
    add  a2, a1, zero
    add  a3, a0, zero

loop:
    add  a4, a3, a4
    addi a3, a3, 1
    blt  a3, a2, loop

    add  a0, a4, zero
    ret
```

## 26. Explanation of Assembly Instructions

### Initialize Sum Register

```asm
add a4, a0, zero
```

Copies the starting value into register a4.

### Initialize Ending Limit

```asm
add a2, a1, zero
```

Copies the ending limit into register a2.

### Initialize Counter

```asm
add a3, a0, zero
```

Initializes the counter with the starting value.

### Addition Operation

```asm
add a4, a3, a4
```

Adds the current counter value to the sum.

### Increment Operation

```asm
addi a3, a3, 1
```

Increments the counter by one.

### Branch if Less Than

```asm
blt a3, a2, loop
```

Checks whether a3 is less than a2.

If true, execution returns to the loop label.

If false, execution continues to the next instruction.

### Return Final Result

```asm
add a0, a4, zero
ret
```

Copies the final sum into a0 and returns to the C program.

---

## 27. Register Values During Execution

Initial register values:

| Register | Value | Purpose |
|---|---:|---|
| a0 | 1 | Starting number |
| a1 | 10 | Ending limit |
| a2 | 10 | Loop limit |
| a3 | 1 | Counter |
| a4 | 1 | Initial sum |

### Loop Execution Table

| Iteration | Counter (a3) | Sum (a4) |
|---|---:|---:|
| Initial | 1 | 1 |
| 2 | 2 | 3 |
| 3 | 3 | 6 |
| 4 | 4 | 10 |
| 5 | 5 | 15 |
| 6 | 6 | 21 |
| 7 | 7 | 28 |
| 8 | 8 | 36 |
| 9 | 9 | 45 |
| Exit | 10 | 45 |

When the counter reaches 10, the condition:

```asm
blt a3, a2, loop
```

becomes false.

The loop terminates.

The final result is 45.

---

# COMPILATION AND EXECUTION

## 28. Directory Structure

Keep both files in the same directory.

```text
sum_project/
│
├── sum1ton.c
└── load.s
```

## 29. Compile and Link

For a compatible RV64 bare-metal toolchain:

```bash
riscv64-unknown-elf-gcc -march=rv64i -mabi=lp64 sum1ton.c load.s -o sum1ton
```

This command:

1. Compiles the C program.
2. Assembles the Assembly program.
3. Links both programs.
4. Generates the executable.

For Spike with a compatible RISC-V Proxy Kernel:

```bash
spike pk sum1ton
```

Expected output:

```text
Sum of numbers from 1 to 9 is 45
```

Note: Spike execution requires an executable compatible with the installed Proxy Kernel environment. If using a bare-metal toolchain, the required runtime and linker configuration must also be provided.

## 30. Disassemble the Executable

To inspect the generated machine instructions:

```bash
riscv64-unknown-elf-objdump -d sum1ton
```

This displays the disassembled RISC-V machine code.

It helps us understand how the compiler and assembler translate C and Assembly programs into machine instructions.

---

# PART 11: IMPORTANT INSTRUCTIONS

| Instruction | Meaning |
|---|---|
| ADD | Adds two registers |
| ADDI | Adds an immediate value |
| LD | Loads a doubleword |
| SD | Stores a doubleword |
| BLT | Branch if less than |
| J | Unconditional jump |
| MV | Copies a register value |
| RET | Returns from a function |

---

# PART 12: IMPORTANT CONCEPTS LEARNED

1. Application Binary Interface (ABI).
2. Application Programming Interface (API).
3. Instruction Set Architecture (ISA).
4. RISC-V RV32 and RV64 architectures.
5. XLEN and register width.
6. RISC-V 32 integer registers.
7. Little-endian and big-endian memory organization.
8. Doubleword memory allocation.
9. Load Doubleword (LD).
10. Store Doubleword (SD).
11. ADD and ADDI instructions.
12. R-Type, I-Type, S-Type and B-Type formats.
13. ABI register naming conventions.
14. Function arguments using a0–a7.
15. Return values using a0 and a1.
16. Function calls between C and Assembly.
17. Assembly loops and conditional branching.
18. Compilation and linking.
19. Spike simulation.
20. Disassembly using RISC-V objdump.

---

# CONCLUSION

In RISC-V Day 2, we studied the Application Binary Interface and understood how application programs communicate with the processor through standard register conventions.

We learned about the 32 integer registers, their ABI names, memory allocation for doublewords, little-endian memory organization, and different RISC-V instruction formats.

We also studied how C programs call Assembly functions using ABI conventions. In the practical implementation, we created two separate files, `sum1ton.c` and `load.s`, to calculate the sum of numbers from 1 to 9.

The Assembly function performs the calculation and returns the final result through the a0 register.

**Final Expected Output:**

```text
Sum of numbers from 1 to 9 is 45
```

**Learning Outcome:** Understanding RISC-V ABI conventions, register usage, memory operations, Assembly function calls, and integration of C and Assembly programs.
