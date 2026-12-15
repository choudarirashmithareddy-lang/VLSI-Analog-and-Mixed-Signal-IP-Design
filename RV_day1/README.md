
# RISC-V Day 1 – Introduction to RISC-V ISA and GNU Compiler Toolchain

## Course Overview

This course introduces the RISC-V Instruction Set Architecture (ISA), GNU compiler toolchain, integer number representation, and RISC-V software development tools.

### Course Topics

- Introduction to RISC-V ISA.
- GNU compiler toolchain.
- RISC-V basic keywords.
- From applications to hardware.
- RISC-V instruction sets and extensions.
- ABI and register names.
- Memory allocation and stack pointer.
- Signed and unsigned integer representation.
- RISC-V GCC compilation and disassembly.
- Spike simulation and debugging.

---

# Introduction to RISC-V Basic Keywords

##  Introduction

RISC-V is an open-standard Instruction Set Architecture (ISA) based on Reduced Instruction Set Computer (RISC) principles.

### Important Terms

| Term | Full Form / Description |
|---|---|
| ISA | Instruction Set Architecture |
| ABI | Application Binary Interface |
| RISC | Reduced Instruction Set Computer |
| RV32I | 32-bit Base Integer ISA |
| RV64I | 64-bit Base Integer ISA |
| M Extension | Multiplication and Division |
| F Extension | Single-Precision Floating Point |
| D Extension | Double-Precision Floating Point |
| MSB | Most Significant Bit |
| LSB | Least Significant Bit |

## From Applications to Hardware

Applications are generally written using high-level programming languages such as C.

The processor cannot directly execute a C program. The program must be converted into machine-level instructions.

### Compilation Flow

C Program → Compiler → Assembly Code → Assembler → Machine Code → Processor

### C Programs Used in This Course

**Integer operations:**
- Addition
- Multiplication
- Division

**Floating-point operations:**
- Floating-point addition
- Floating-point multiplication
- Floating-point division

The compiler translates C programs into RISC-V assembly instructions.

These instructions are then converted into machine code that the processor can execute.

## Detailed Description of Course Content

The course covers the following topics:

1. Pseudo instructions.
2. RV32I and RV64I base integer instruction sets.
3. RV64M multiplication and division extension.
4. RV64F single-precision floating-point extension.
5. RV64D double-precision floating-point extension.
6. ABI and register names.
7. Memory allocation and stack pointer.
8. Signed and unsigned integer representation.
9. RISC-V instruction formats and execution.

### Pseudo Instructions

Pseudo instructions are simplified assembly instructions provided by the assembler.

Examples:

| Instruction | Meaning |
|---|---|
| LI | Load Immediate |
| LA | Load Address |
| MV | Move |
| NOP | No Operation |

Example:

```asm
li a0, 10
mv a1, a0
nop
```

Note:
- LI, LA, MV and NOP are pseudo instructions.
- ADD and ADDI are actual RISC-V instructions.

### RV32I and RV64I

**RV32I**
- 32-bit base integer instruction set.
- Uses a 32-bit register width.

**RV64I**
- 64-bit base integer instruction set.
- Uses a 64-bit register width.
- Supports 64-bit integer operations.

### M Extension

The M extension provides multiplication and division instructions.

| Instruction | Description |
|---|---|
| MUL | Multiplication |
| MULH | Signed multiplication, high half |
| DIV | Signed division |
| DIVU | Unsigned division |
| REM | Signed remainder |
| REMU | Unsigned remainder |

### F and D Extensions

**F Extension**
- Supports single-precision floating-point operations.

**D Extension**
- Supports double-precision floating-point operations.

RV64IMFD represents RV64I with the M, F and D extensions.

### ABI – Application Binary Interface

ABI defines how software components interact at the binary level.

It specifies:
- Register usage.
- Function calling conventions.
- Argument passing.
- Return values.
- Stack organization.

### Important ABI Registers

| ABI Name | Register | Purpose |
|---|---|---|
| zero | x0 | Always contains zero |
| ra | x1 | Return address |
| sp | x2 | Stack pointer |
| gp | x3 | Global pointer |
| tp | x4 | Thread pointer |
| t0 | x5 | Temporary register |
| s0/fp | x8 | Saved register / Frame pointer |
| a0 | x10 | Function argument / Return value |
| a1 | x11 | Function argument / Return value |

Example:

```asm
add a0, a1, a2
```

This adds the values in registers a1 and a2 and stores the result in a0.

### Memory Allocation and Stack Pointer

The processor uses memory to store data and instructions.

Load and store instructions transfer data between memory and registers.

The stack is a memory area used during function calls. It can store temporary data and saved registers.

The stack pointer is represented by `sp`, which corresponds to register `x2`.

| Instruction | Description |
|---|---|
| LW | Load Word |
| SW | Store Word |
| LD | Load Doubleword |
| SD | Store Doubleword |

Example:

```asm
ld a0, 0(sp)
sd a0, 8(sp)
```

---

# Labwork for RISC-V Software Toolchain

This section covers practical work using the RISC-V software toolchain.

## C Program to Compute Sum from 1 to N

### Objective

To write a C program that calculates the sum of integers from 1 to N.

### Basic Formula

Sum = 1 + 2 + 3 + ... + N

Mathematical formula:

Sum = N × (N + 1) / 2

### C Program

```c
#include <stdio.h>

int main()
{
    int n, sum = 0;

    printf("Enter a number: ");
    scanf("%d", &n);

    for (int i = 1; i <= n; i++)
    {
        sum = sum + i;
    }

    printf("Sum from 1 to %d = %d\n", n, sum);

    return 0;
}
```

### Example

Input:

```text
Enter a number: 5
```

Output:

```text
Sum from 1 to 5 = 15
```

### Explanation

For N = 5:

Sum = 1 + 2 + 3 + 4 + 5

Sum = 15

The program uses a loop to add all integers from 1 to N.

## RISC-V GCC Compile and Disassemble

### Objective

To understand how a C program is compiled using the RISC-V GCC compiler and how the generated executable or object file can be disassembled.

### Important Concepts

**RISC-V GCC Compiler**

The RISC-V GCC compiler converts C source code into RISC-V machine instructions.

**Compilation**

Compilation converts source code into a lower-level representation suitable for the target architecture.

**Disassembly**

Disassembly converts machine-code instructions into human-readable assembly instructions.

### Basic Compilation Flow

C Source Code → RISC-V GCC → RISC-V Object / Executable → Disassembly

### Important Tool

`riscv64-unknown-elf-gcc` – RISC-V GCC cross-compiler commonly used in bare-metal toolchains.

`riscv64-unknown-elf-objdump` – Tool used to display assembly instructions from object files or executables.

### Commands

The exact compiler options and commands depend on the installed toolchain and the lab instructions.

##  Spike Simulation and Debug

### Objective

To understand how RISC-V programs can be simulated and debugged using Spike.

### What is Spike?

Spike is a RISC-V ISA simulator.

It simulates the execution of RISC-V instructions and helps understand processor behavior.

### What is Debugging?

Debugging is the process of examining program execution to identify errors and understand how instructions execute.

### Basic Execution Flow

RISC-V Program → Spike Simulator → Instruction Execution → Program Output

### Important Tool

**Spike:** RISC-V ISA simulator used to run RISC-V programs.

**Debugging:** Helps inspect program execution and understand the behavior of instructions.

---

# Integer Number Representation

Integer number representation explains how computers represent positive and negative numbers using binary bits.

## 64-bit Number System for Unsigned Numbers

### 1. Introduction to Number Systems

Humans normally use the decimal number system, while computers use the binary number system.

**Decimal Number System**
- Uses digits from 0 to 9.
- Base value is 10.

**Binary Number System**
- Uses only 0 and 1.
- Base value is 2.
- Used by computers to represent data and instructions.

Example:

Decimal 5 = Binary 101

### 2. 64-Bit Number Representation

In a 64-bit system, a number is represented using 64 bits.

The 64-bit representation can be divided into:
- Lower 32 bits.
- Higher 32 bits.

Bit positions are numbered from 0 to 63.

- Bit 0 is the Least Significant Bit (LSB).
- Bit 63 is the Most Significant Bit (MSB).

| Part | Bit Positions |
|---|---|
| Lower 32 bits | 0–31 |
| Higher 32 bits | 32–63 |

### 3. Bit, Byte, Word and Doubleword

**Bit:** The smallest unit of digital information. It can be 0 or 1.

**Byte:** A group of 8 bits.

**Word:** In this RISC-V context, a word contains 32 bits.

**Doubleword:** A doubleword contains 64 bits.

| Term | Size |
|---|---|
| Bit | 1 binary digit |
| Byte | 8 bits |
| Word | 32 bits |
| Doubleword | 64 bits |

### 4. Number of Binary Patterns

Each bit can have two possible values: 0 or 1.

For n bits:

Number of possible patterns = 2^n

Examples:

| Number of Bits | Number of Patterns |
|---|---|
| 1 | 2 |
| 2 | 4 |
| 3 | 8 |
| 4 | 16 |
| 8 | 256 |
| 64 | 2^64 |

For 3 bits, the possible patterns are:

```text
000
001
010
011
100
101
110
111
```

There are 8 possible patterns.

For unsigned 3-bit numbers, the range is 0 to 7.

### 5. Binary to Decimal Conversion

Each binary bit has a positional weight based on powers of 2.

Formula:

Decimal Value = Sum of (Bit × 2^Position)

Example: Convert 1011 into decimal.

| Bit | Position | Calculation |
|---|---|---|
| 1 | 3 | 1 × 2^3 = 8 |
| 0 | 2 | 0 × 2^2 = 0 |
| 1 | 1 | 1 × 2^1 = 2 |
| 1 | 0 | 1 × 2^0 = 1 |

Total:

8 + 0 + 2 + 1 = 11

Therefore:

(1011)₂ = (11)₁₀

### 6. Unsigned Integer Representation

Unsigned integers represent only non-negative values.

They do not represent negative numbers.

For an n-bit unsigned number:

Minimum value = 0

Maximum value = 2^n − 1

### Unsigned 64-Bit Range

Minimum value = 0

Maximum value = 2^64 − 1

Therefore:

**Unsigned 64-bit range = 0 to 2^64 − 1**

All 64 bits are used to represent the magnitude of the number.

---

## L2 – 64-bit Number System for Signed Numbers

### 1. Introduction to Signed Numbers

Signed integers represent both positive and negative numbers.

Computers commonly use the Two's Complement method to represent negative integers.

### 2. Two's Complement Method

To find the negative representation of a binary number:

1. Write the positive binary number.
2. Invert all bits (change 0 to 1 and 1 to 0).
3. Add 1 to the inverted result.

### 3. Example: Representing -2 Using 8 Bits

Positive 2:

```text
00000010
```

Invert all bits:

```text
11111101
```

Add 1:

```text
11111110
```

Therefore, the 8-bit two's complement representation of -2 is:

```text
11111110
```

### 4. Example: Representing -1 Using 8 Bits

Positive 1:

```text
00000001
```

Invert all bits:

```text
11111110
```

Add 1:

```text
11111111
```

Therefore, the 8-bit two's complement representation of -1 is:

```text
11111111
```

### 5. MSB and Signed Numbers

MSB stands for Most Significant Bit.

In signed two's complement representation:

- MSB = 0 indicates a non-negative number.
- MSB = 1 indicates a negative number.

Important:

The MSB acts as a sign indicator when the binary pattern is interpreted as a signed two's complement number.

For unsigned numbers, every bit contributes to the magnitude.

### 6. Signed 64-Bit Integer Range

For an n-bit signed two's complement number:

Minimum value = −2^(n−1)

Maximum value = 2^(n−1) − 1

For a 64-bit signed integer:

Minimum value = −2^63

Maximum value = 2^63 − 1

Therefore:

**Signed 64-bit range = −2^63 to 2^63 − 1**

### 7. Important Observation

The negative range contains one additional value compared with the positive range because zero is included on the non-negative side.

---

# Signed vs Unsigned Integer Representation

| Feature | Unsigned | Signed |
|---|---|---|
| Represents | Non-negative numbers | Positive and negative numbers |
| Negative numbers | No | Yes |
| Representation | Binary magnitude | Two's complement |
| MSB meaning | Part of magnitude | Sign indicator |
| 64-bit minimum | 0 | −2^63 |
| 64-bit maximum | 2^64 − 1 | 2^63 − 1 |

---

# Important Formulas

### Number of Binary Patterns

Number of patterns = 2^n

### Unsigned n-Bit Range

0 to 2^n − 1

### Signed n-Bit Two's Complement Range

−2^(n−1) to 2^(n−1) − 1

### Binary to Decimal Conversion

Decimal Value = Sum of (Bit × 2^Position)

### Memory Units

- 1 Byte = 8 Bits
- 1 Word = 32 Bits
- 1 Doubleword = 64 Bits

---

# Key Takeaways

- RISC-V is an open-standard Instruction Set Architecture.
- C programs are converted into assembly and machine code.
- RV64I is the 64-bit base integer instruction set.
- M, F and D are additional RISC-V extensions.
- ABI defines software-level conventions for register usage and function calls.
- The stack pointer is represented by `sp` or register `x2`.
- Computers represent data using binary numbers.
- One byte contains 8 bits.
- One word contains 32 bits in this course's RISC-V context.
- One doubleword contains 64 bits.
- The number of patterns represented by n bits is 2^n.
- Unsigned numbers represent non-negative values.
- Signed numbers use two's complement representation.
- RISC-V GCC compiles programs for the RISC-V architecture.
- Disassembly displays machine instructions in assembly form.
- Spike simulates RISC-V instruction execution.

---


