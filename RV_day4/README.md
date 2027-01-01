

# RISC-V Processor Design Using TL-Verilog and Makerchip

## 1. Introduction

A processor executes instructions by following a sequence of operations. First, it retrieves an instruction from instruction memory. The instruction is then decoded to identify the required operation and operands. The processor reads the required register values, performs the operation, accesses data memory if necessary, and stores the final result in the destination register.

Branch and jump instructions can modify the normal execution sequence by changing the Program Counter (PC).

This workshop focuses on developing a RISC-V processor step by step using TL-Verilog and Makerchip. The implementation starts with basic instruction fetching and gradually adds instruction decoding, register-file operations, arithmetic execution, and branch control. Later, pipeline concepts are introduced along with mechanisms for handling hazards and maintaining correct instruction execution.

## 2. Objectives

The main goals of this workshop are:

- Learn the fundamentals of RISC-V architecture and the RV32I instruction set.
- Understand the functions of the Program Counter, instruction memory, decoder, register file, ALU, and data memory.
- Develop the basic processor datapath.
- Implement instruction execution and register write-back operations.
- Understand how branch and jump instructions control program flow.
- Explore pipelining and the relationship between pipeline stages.
- Study data hazards and control hazards.
- Verify processor operation using a program that calculates the sum of integers from 1 to 9.
- Perform additional verification using memory-related instructions.

## 3. Key Architecture Concepts

| Term | Description |
|---|---|
| ISA | Defines the instructions and behaviour supported by a processor. |
| RV32I | The 32-bit base integer instruction set of RISC-V. |
| PC | Stores the address of the instruction currently being fetched. |
| IMem | Stores the processor instructions. |
| DMem | Stores data used by load and store instructions. |
| Decoder | Examines instruction fields and generates the required control signals. |
| RF | Contains the general-purpose registers used to store operands and results. |
| ALU | Performs arithmetic, logical, shift, and comparison operations. |
| Immediate | A constant value included within an instruction. |
| Pipeline | Allows different instructions to execute in separate stages at the same time. |
| Hazard | A situation that affects the normal progress of instructions in a pipeline. |
| Bypass / Forwarding | Transfers a result directly to another instruction without waiting for register write-back. |
| Valid | Identifies whether a pipeline stage contains an active instruction. |
| IPC | Represents the number of instructions completed per clock cycle. |

## 4. Overview of RISC-V Processor Construction

The workshop aims to develop a working RISC-V processor by implementing its hardware components in a structured manner. The design begins with a limited set of instructions and gradually moves towards a pipelined processor supporting most of the RV32I base integer instruction set.

### Important Components

- **RISC-V:** An open instruction-set architecture that defines the instructions and behaviour supported by compatible processors.
- **Processor Core:** The hardware unit responsible for fetching, decoding, and executing instructions.
- **RV32I:** The basic 32-bit integer instruction set used as the foundation for the processor implementation.

### Main Blocks in the Processor

The processor datapath contains several interconnected hardware units:

- **Program Counter (PC):** Maintains the address of the next instruction to be fetched.
- **Increment Logic:** Increases the PC by 4 bytes during normal sequential instruction execution.
- **Instruction Memory (IMem):** Provides the instruction corresponding to the address supplied by the PC.
- **Decoder:** Identifies the instruction format, operation, register fields, and immediate value.
- **Register File (RF):** Supplies source operands and stores the results produced by instructions.
- **Arithmetic Logic Unit (ALU):** Executes the required arithmetic or logical operation.
- **Data Memory (DMem):** Handles data transfers performed by load and store instructions.
- **Branch Target Logic:** Calculates branch addresses and determines whether the PC must be redirected.
- **Write-Back Logic:** Selects the appropriate result, such as an ALU output or memory data, for storage in the destination register.

*Retain the original RISC-V processor block diagram here.*

### Processor Implementation Sequence

The processor is constructed through a series of smaller implementation tasks. The major stages are:

1. Develop the Program Counter.
2. Connect the instruction memory.
3. Decode the fetched instruction.
4. Read the required operands from the register file.
5. Perform operations using the ALU.
6. Write the calculated result into the destination register.
7. Implement branch-target calculation and PC redirection.
8. Introduce data memory and additional instruction support.

The design is developed incrementally. Each hardware block is connected and checked before proceeding to the next stage.

*Retain the original implementation-plan diagram here.*

## 5. Practical Implementation Labs

### 5.1 RISC-V Starting Code

The workshop begins with the RISC-V starter project available in the MYTH Workshop repository.

The initial project contains:

- A basic RISC-V assembler implemented using `m4_asm` macros.
- Instruction memory containing a sample program.
- A program that calculates the sum of integers from 1 to 9.
- Initial register-file and memory code provided as commented sections.
- Processor visualization support.

The expected result of the sample program is:

\[
1+2+3+4+5+6+7+8+9=45
\]

The final value should be available in register `x10`.

The workshop follows the Test-Driven Development (TDD) approach. Expected outputs and signal behaviour are identified first, and the hardware implementation is then developed to satisfy those requirements.

### 5.2 Next Program Counter

The first implementation task is to establish the behaviour of the Program Counter.

The PC is represented by the 32-bit signal:

`$pc[31:0]`

The implementation includes the following operations:

- Set the PC to zero when the previous cycle indicates reset through `>>1$reset`.
- Increase the PC by 4 bytes during normal sequential execution.
- Keep branch redirection for a later implementation stage.

**Simulation verification:**

The PC waveform should show the following sequence:

`0, 4, 8, 12, 16, ...`

This confirms that the processor is moving to the next 32-bit instruction during normal execution.

*Retain the original Next PC screenshot here.*

### 5.3 Instruction Fetch – Part 1

In this stage, instruction memory and processor visualization are added to the design.

The relevant module-instantiation statements are enabled:

- `//m4+imem(@1)`
- `//m4+cpu_viz(@4)`

After enabling the modules, the design is compiled.

Any compilation errors can help identify missing signals, incorrect signal names, or timing-scope mismatches. These issues must be resolved by connecting the required interfaces.

### 5.4 Instruction Fetch – Part 2

This stage establishes the connection between the Program Counter and instruction memory.

The instruction memory interface uses the following signals:

| Signal | Purpose |
|---|---|
| `$imem_rd_en` | Enables instruction-memory reading during normal operation. |
| `$imem_rd_addr` | Specifies the address of the instruction to be accessed. |
| `$imem_rd_data[31:0]` | Carries the fetched 32-bit instruction. |
| `$instr[31:0]` | Stores the instruction received from instruction memory. |

The memory address is obtained using:

`$pc[M4_IMEM_INDEX_CNT+1:2]`

The fetched instruction is connected to `$instr[31:0]` for use in the decoding stage.

*Retain the original Instruction Fetch screenshot here.*

## 6. Instruction Decoding

The decoder is responsible for interpreting the instruction received from instruction memory. It examines different portions of the 32-bit instruction and generates control information for the remaining processor blocks.

Important instruction fields include:

- `opcode`
- `rd`
- `rs1`
- `rs2`
- `funct3`
- `funct7`
- `imm`

These fields help determine the instruction category, source registers, destination register, operation, and immediate operand.

*Retain the original Decoder diagram here.*

### 6.1 Instruction Format Identification

RISC-V defines six basic instruction formats in the RV32I instruction set.

| Format | Purpose |
|---|---|
| R-type | Performs operations using register operands. |
| I-type | Supports immediate arithmetic, load operations, and `JALR`. |
| S-type | Used for store instructions. |
| B-type | Used for conditional branch operations. |
| U-type | Supports upper-immediate operations such as `LUI` and `AUIPC`. |
| J-type | Used for unconditional jump instructions such as `JAL`. |

The instruction format is identified using the bits:

`instr[6:2]`

The decoder uses wildcard comparison (`==?`) and logical OR operations to generate format-identification signals such as `$is_i_instr`.

*Retain the original Instruction Types Decode screenshot here.*

### 6.2 Immediate Value Extraction

An immediate value is a constant encoded within an instruction. Since its bit positions vary between instruction formats, the decoder must reconstruct the correct 32-bit value.

The signal used for the reconstructed immediate is:

`$imm[31:0]`

The immediate extraction process differs for each format:

- **I-type:** Uses `instr[30:20]` and extends the sign bit from `instr[31]`.
- **S-type:** Combines the separated immediate fields and performs sign extension.
- **B-type:** Reconstructs the branch offset from its split fields, including an implicit zero in the least significant position.
- **U-type:** Places the upper immediate bits in positions `[31:12]` and fills the lower bits with zeros.
- **J-type:** Combines the separated jump-offset fields, includes the alignment bit, and performs sign extension.

These operations ensure that the processor obtains the correct immediate value for each instruction format.

*Retain the original Immediate Decode screenshot here.*

### 6.3 Extraction of Instruction Fields

After identifying the instruction format, the decoder extracts the remaining fields.

| Signal | Bit positions | Function |
|---|---|---|
| `$funct7` | `instr[31:25]` | Provides additional operation information. |
| `$funct3` | `instr[14:12]` | Helps identify the specific operation. |
| `$rs1` | `instr[19:15]` | Identifies the first source register. |
| `$rs2` | `instr[24:20]` | Identifies the second source register. |
| `$rd` | `instr[11:7]` | Specifies the destination register. |
| `$opcode` | `instr[6:0]` | Identifies the main instruction category. |

Each register index is 5 bits wide because RV32I contains 32 general-purpose register positions.

*Retain the original Instruction Field Decode screenshot here.*

### 6.4 Validity of Instruction Fields

Not every instruction uses all the available register fields. For example, an immediate instruction does not use the `rs2` field as a source-register index.

To avoid treating unused instruction bits as valid register addresses, the design introduces validity signals.

The TL-Verilog conditional assignment:

`?$rs2_valid`

is used to control when the second source-register field is meaningful.

The `$rs2_valid` signal is enabled for R-type, S-type, and B-type instructions. Similar validity controls are used for the first source register, destination register, and immediate value.

### 6.5 Decoding RV32I Operations

The decoder combines selected instruction fields to identify the required operation.

The combined decoding signal is:

`$dec_bits[10:0]`

It is formed using:

`{$funct7[5], $funct3, $opcode}`

The implementation covers the RV32I operations considered in the workshop, excluding `FENCE`, `ECALL`, and `EBREAK`.

The initial focus is on:

- Branch instructions.
- `ADD`
- `ADDI`

The `BOGUS_USE(...)` macro is used to indicate signals that have been declared but are not yet connected to the ALU implementation. This helps manage unused-signal compiler warnings during incremental development.

*Retain the original RV32I Operations Decode screenshot here.*

## 7. Register File Operations

The register file stores the processor's general-purpose registers. It provides source operands to the execution unit and accepts calculated results during write-back.

### 7.1 Reading Register Values

The source register addresses are obtained from the decoded instruction fields `$rs1` and `$rs2`.

The register-file module is instantiated using:

`m4+rf(@1, @1)`

The read interface includes:

- Read enable signals controlled by `$rs1_valid` and `$rs2_valid`.
- Read-address inputs connected to `$rs1` and `$rs2`.
- Two output values representing the selected source registers.

The returned operand values are connected to:

- `$src1_value[31:0]`
- `$src2_value[31:0]`

These signals provide the data required by the ALU.

**Simulation observation:** In the workshop's initial register-file model, registers are initialized to their own index values after reset. For example, `x5` contains 5. This behaviour is used as a convenient aid when observing register-file operations.

### 7.2 Register File Write-Back

After an instruction is executed, the calculated result may need to be written into the destination register.

The write operation requires:

- A write-enable signal.
- Destination register index `$rd`.
- Write data `$result`.

The write operation is permitted when `$rd_valid` is asserted.

**Important RISC-V rule:** Register `x0` must always contain zero. Therefore, the write-enable condition must prevent updates when:

`$rd == 5'b0`

This ensures that the architectural behaviour of register `x0` is maintained.

*Retain the original Register File Read and Write screenshots here.*

### 7.3 Internal Structure of a Register Array

A register array can be understood through three basic elements:

1. Storage locations that hold individual register values.
2. Address comparators and enable logic that select the register to be written.
3. Multiplexer logic that selects the required register during a read operation.

The workshop's general storage-array diagram uses 6-bit indices. However, RV32I requires 5-bit register indices because it supports 32 register positions.

*Retain the original Register Array diagram here.*

### 7.4 Detailed Register File Implementation

The detailed register-file structure contains two independent read ports and one write port.

The read ports allow the processor to obtain two source operands, while the write port stores the result of an executed instruction.

TL-Verilog timing alignment, including `>>1$value`, is used to ensure that signals are available in the appropriate timing region.

*Retain the original detailed Register File screenshot here.*

## 8. Branch Instruction Implementation

Branch instructions allow the processor to change its normal sequential execution flow based on a comparison between register values.

### 8.1 Checking Branch Conditions

The processor calculates the branch decision using the `$taken_br` signal.

The six conditional branch instructions are supported as follows:

| Instruction | Condition |
|---|---|
| BEQ | Branch when both operands are equal. |
| BNE | Branch when the operands are different. |
| BLT | Branch when the first operand is signed less than the second. |
| BGE | Branch when the first operand is signed greater than or equal to the second. |
| BLTU | Branch when the first operand is unsigned less than the second. |
| BGEU | Branch when the first operand is unsigned greater than or equal to the second. |

The comparison logic must distinguish between signed and unsigned values when evaluating the corresponding branch conditions.

### 8.2 Calculating the Branch Target

When the branch condition is satisfied, the processor must calculate the target address and update the Program Counter.

The branch target is calculated using:

`$br_tgt_pc = $pc + $imm`

The PC selection logic then chooses the branch target when the delayed branch decision `>>1$taken_br` is asserted.

If the branch is not taken, normal sequential execution continues.

**Verification milestone:** After implementing the branch logic, the sample program that calculates the sum of integers from 1 to 9 can complete its loop and produce the expected result of `45`.

*Retain the original Branch Logic and Branch Target screenshots here.*

## 9. Processor Verification

Verification is performed to confirm that the processor executes the sample program correctly.

The testbench checks the destination register `x10` to determine whether the expected result has been obtained.

The architectural pass condition is:

`cpu/xreg[10] == 45`

When this condition becomes true, the Makerchip simulation displays a pass indication.

This confirms that the processor has successfully completed the sample summation program.

*Retain the original Testbench screenshot here.*

## 10. Conclusion

The workshop demonstrates the development of a RISC-V processor using TL-Verilog and Makerchip. Starting with Program Counter generation and instruction fetching, the implementation progresses through instruction decoding, register-file operations, ALU execution, and branch handling.

The practical exercises provide an understanding of how individual processor components work together to execute instructions. The sample program that calculates the sum of integers from 1 to 9 is used to check the correctness of the implemented processor.

The workshop also introduces important concepts needed for more advanced processor development, including pipelining, instruction validity, data forwarding, and hazard management.

