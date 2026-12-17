32-Bit Pipelined RISC-V ALU & Register File (Verilog)

A synthesizable 32-bit pipelined Arithmetic Logic Unit (ALU) and 32x32 Register File designed in Verilog HDL, compliant with the RISC-V (RV32I) instruction set architecture.

📌 Architecture Overview

• Datapath Width: 32-bit operands and output
• Pipeline Stages: [Insert number of stages, e.g., 2-stage pipeline with registered outputs]
• Register File: 32 x 32-bit dual-read, single-write port architecture (x0 hardwired to 0)
• Status Flags: Zero (Z), Negative (N), Carry (C), Overflow (V)

📊 Simulation & Waveform Proof

Verified using a self-checking testbench in [Insert Simulator, e.g., Icarus Verilog / Vivado / ModelSim] and visualized in GTKWave.

Key Verified Scenarios

1. Arithmetic & Overflow: Verified signed/unsigned ADD and SUB with boundary overflow flag assertions.
2. Logical & Shift Operations: Verified AND, OR, XOR, SLL, SRL, and SRA across pipeline cycles.
3. Register Bypassing / Write-Read: Confirmed x0 immutability and synchronous write-back behavior.

⚙️ Supported Operations (Opcode Table)


alu_ctrl[3:0]	Operation	Description	Flags Affected
0000
	ADD	Signed/Unsigned Addition (A + B)	Z, N, C, V
0001
	SUB	Signed/Unsigned Subtraction (A - B)	Z, N, C, V
0010
	AND	Bitwise AND (A & B)	Z, N
0011
	OR	Bitwise OR (A | B)	Z, N
0100
	XOR	Bitwise XOR (A ^ B)	Z, N
0101
	SLL	Shift Left Logical (A << B[4:0])	Z, N
0110
	SRL	Shift Right Logical (A >> B[4:0])	Z, N
0111
	SRA	Shift Right Arithmetic ($signed(A) >>> B[4:0])	Z, N
1000
	SLT	Set Less Than Signed ((A < B) ? 1 : 0)	Z

**author lohith venkat sai
