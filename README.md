# VLSI Analog and Mixed-Signal IP Design | RISC-V Training

## Overview

This repository documents my learning journey, hands-on experiments, and practical exercises as part of the **Integrated Skill Enhancement-II: VLSI Analog and Mixed-Signal IP Design** training program associated with **VLSI System Design (VSD)** at **Anurag University**.

The initial phase of the training focuses on RISC-V architecture, Instruction Set Architecture (ISA), software toolchains, C programming, assembly language, Application Binary Interface (ABI), and instruction-level simulation.

The objective is to understand the relationship between software and hardware, explore processor architecture, and build a strong foundation for further learning in RTL design, functional verification, and VLSI implementation.

---

## Training Objectives

- Understand the fundamentals of RISC-V architecture.
- Explore the RISC-V Instruction Set Architecture (ISA).
- Understand the software-to-hardware execution flow.
- Write and compile C programs.
- Learn RISC-V GCC cross-compilation.
- Analyze machine instructions using disassembly.
- Execute RISC-V programs using Spike simulation.
- Understand RISC-V registers and their functions.
- Study Application Binary Interface (ABI) conventions.
- Understand function calling conventions and argument passing.
- Explore the interaction between C programming and RISC-V assembly.

---

## Day-wise Training Progress

| Day | Module | Documentation |
|---|---|---|
| Day 01 | RISC-V Software Toolchain | [RV Day 1](https://github.com/choudarirashmithareddy-lang/VLSI-Analog-and-Mixed-Signal-IP-Design/tree/main/RV_day1) |
| Day 02 | RISC-V ABI and Function Calling | [RV Day 2](https://github.com/choudarirashmithareddy-lang/VLSI-Analog-and-Mixed-Signal-IP-Design/tree/main/RV_day2) |

---

## Day 01 – RISC-V Software Toolchain

The first day focuses on understanding the RISC-V software development environment and learning how C programs are compiled and executed on a RISC-V target architecture.

### Topics Covered

- Introduction to the RISC-V software toolchain.
- Understanding the RISC-V compilation flow.
- Writing C programs for basic arithmetic operations.
- C program to calculate the sum from 1 to N.
- RISC-V GCC cross-compilation.
- Understanding compiler options and target architecture.
- Generating RISC-V object files.
- Disassembling programs using RISC-V Objdump.
- Understanding RISC-V assembly instructions.
- Spike simulation and debugging.
- Executing RISC-V programs using the Proxy Kernel.

### Practical Exercises

**1. C Program to Compute Sum From 1 to N**

Writing and executing a C program to calculate the sum of natural numbers.

**2. RISC-V GCC Compile and Disassemble**

Cross-compiling C programs using the RISC-V GNU toolchain and examining the generated instructions using Objdump.

Example:

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c
```

Disassembly:

```bash
riscv64-unknown-elf-objdump -d sum1ton.o
```

**3. Spike Simulation and Debugging**

Executing RISC-V programs using the Spike ISA simulator and analyzing program execution.

Example:

```bash
spike pk sum1ton.o
```

### Practical Learning Outcomes

- Understood the basic RISC-V software toolchain.
- Practiced C programming and cross-compilation.
- Generated and analyzed RISC-V object files.
- Explored machine instructions through disassembly.
- Executed RISC-V programs using Spike.

[**View RV Day 1 – Detailed Documentation**](https://github.com/choudarirashmithareddy-lang/VLSI-Analog-and-Mixed-Signal-IP-Design/tree/main/RV_day1)

---

## Day 02 – RISC-V Application Binary Interface (ABI)

The second day focuses on understanding the RISC-V Application Binary Interface and how functions communicate with each other at the processor architecture level.

It introduces register conventions, function arguments, return values, and the relationship between C programs and RISC-V assembly instructions.

### Topics Covered

- Introduction to Application Programming Interface (API).
- Understanding Application Binary Interface (ABI).
- Difference between API, ABI, and ISA.
- RISC-V register organization.
- General-purpose registers and their purposes.
- ABI register naming conventions.
- Function calling conventions.
- Passing arguments to functions.
- Returning values from functions.
- Caller-saved and callee-saved registers.
- Understanding the return address.
- Stack pointer and register usage.
- C function execution and assembly-level representation.
- Understanding the interaction between C and RISC-V assembly.

### Important RISC-V ABI Registers

| Register | ABI Name | Purpose |
|---|---|---|
| x0 | zero | Constant zero |
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x5–x7 | t0–t2 | Temporary registers |
| x8–x9 | s0–s1 | Saved registers |
| x10–x17 | a0–a7 | Function arguments |
| x18–x27 | s2–s11 | Saved registers |
| x28–x31 | t3–t6 | Temporary registers |

### Practical Learning Outcomes

- Understood the purpose of ABI in RISC-V architecture.
- Studied register naming and calling conventions.
- Learned how function arguments are passed through registers.
- Explored function return mechanisms.
- Understood the relationship between C functions and assembly instructions.
- Analyzed how software functions communicate at the processor level.

[**View RV Day 2 – Detailed Documentation**](https://github.com/choudarirashmithareddy-lang/VLSI-Analog-and-Mixed-Signal-IP-Design/tree/main/RV_day2)

---

## Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| RISC-V ISA | Instruction Set Architecture |
| RV64I | 64-bit base integer instruction set |
| C Programming | High-level programming |
| RISC-V Assembly | Low-level instruction programming |
| GCC | C program compilation |
| RISC-V GNU Toolchain | Cross-compilation |
| RISC-V Objdump | Disassembly and instruction analysis |
| Spike | RISC-V instruction set simulation |
| Proxy Kernel (PK) | RISC-V program execution support |
| Linux Terminal | Command-line development environment |
| GitHub Codespaces | Cloud-based development environment |
| GitHub | Version control and documentation |

---

## Software Execution Flow

The training introduces the flow through which a high-level C program is converted into instructions that can be executed by a RISC-V processor.

```text
       C Source Program
              |
              v
       RISC-V GCC Compiler
              |
              v
        Assembly Code
              |
              v
      Assembler / Linker
              |
              v
       RISC-V Executable
              |
              v
       Spike Simulator
              |
              v
      Instruction Execution
              |
              v
       Program Output
```

This process helps in understanding how software instructions are translated into processor-level operations.

---

## Key Learning Outcomes

Through the practical sessions completed so far, I have developed an understanding of:

- RISC-V architecture and instruction sets.
- C programming and compilation.
- Native compilation and cross-compilation concepts.
- RISC-V GCC toolchain.
- Assembly instruction analysis.
- Object file disassembly.
- Spike simulation and debugging.
- RISC-V register organization.
- Application Binary Interface (ABI).
- Function arguments and return values.
- Software-to-hardware interaction.

---

## Connection to VLSI Design

Understanding RISC-V architecture and its software toolchain provides a foundation for learning processor hardware design.

The concepts explored during this training are connected to the following VLSI design stages:

```text
       RISC-V Architecture
               |
               v
        Instruction Set
               |
               v
       Processor Design
               |
               v
        RTL Development
               |
               v
       Functional Verification
               |
               v
         Logic Synthesis
               |
               v
         Physical Design
               |
               v
        ASIC Implementation
```

The current practical exercises primarily focus on RISC-V software tools, architectural concepts, and functional simulation. The subsequent stages represent the broader hardware design flow.

---

## Repository Structure

```text
VLSI-Analog-and-Mixed-Signal-IP-Design/
|
|-- README.md
|
|-- RV_day1/
|   |-- README.md
|   |-- RV-D1SK2_L1_C_Program_To_Compute_Sum_From_1_to_N
|   |-- RV-D1SK2_L2_RISCV_GCC_Compile_And_Disassemble
|   |-- RV_D1SK2_L3_Spike_Simulation_And_Debug
|
|-- RV_day2/
    |-- README.md
    |-- ABI_Concepts
    |-- Function_Calling
    |-- Practical_Exercises
```

*Note: The listed Day 1 lab titles reflect the training exercises. Day 2 subfolder names are illustrative; retain your actual folder and file names.*

---

## Training Status

**Status: In Progress**

This repository will be updated continuously with new learning modules, practical experiments, source code, compilation commands, simulation results, screenshots, and technical documentation throughout the training program.

---

## Acknowledgements

I would like to express my gratitude to:

- **VLSI System Design (VSD)** for providing the technical training and learning resources.
- **Anurag University** for providing the opportunity to participate in the VLSI skill development program.
- The RISC-V open-source community for its architecture specifications, tools, and development resources.

---

## Author

**Choudari Rashmitha Reddy**

Electronics and Communication Engineering (ECE)

Anurag University

GitHub: [choudarirashmithareddy-lang](https://github.com/choudarirashmithareddy-lang)

---

*Learning | Practicing | Exploring RISC-V and VLSI Design*
