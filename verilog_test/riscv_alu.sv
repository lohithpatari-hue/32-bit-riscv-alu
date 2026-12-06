module riscv_alu (
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic [3:0]  alu_ctrl,
    output logic [31:0] result,
    output logic        zero
);

    // 1. Shared Adder / Subtractor Logic
    logic        is_sub;
    logic [31:0] b_inverted;
    logic [31:0] sum;
    logic        carry_out;
    logic        overflow;

    // Subtract for SUB (1000), SLT (0010), or SLTU (0011)
    assign is_sub     = (alu_ctrl == 4'b1000) || (alu_ctrl == 4'b0010) || (alu_ctrl == 4'b0011);
    assign b_inverted = is_sub ? ~b : b;
    assign {carry_out, sum} = a + b_inverted + {31'd0, is_sub};
    assign overflow   = (a[31] != b[31]) && (sum[31] != a[31]);

    // 2. Signed & Unsigned Less-Than Flags
    logic slt_bit;
    logic sltu_bit;
    assign slt_bit  = sum[31] ^ overflow;
    assign sltu_bit = ~carry_out;

    // 3. Shift Amount (lower 5 bits only per RV32I spec)
    logic [4:0] shamt;
    assign shamt = b[4:0];

    // 4. 10-Operation Output Multiplexer
    always_comb begin
        case (alu_ctrl)
            4'b0000: result = sum;                     // ADD
            4'b1000: result = sum;                     // SUB
            4'b0001: result = a << shamt;              // SLL
            4'b0010: result = {31'd0, slt_bit};        // SLT
            4'b0011: result = {31'd0, sltu_bit};       // SLTU
            4'b0100: result = a ^ b;                   // XOR
            4'b0101: result = a >> shamt;              // SRL
            4'b1101: result = $signed(a) >>> shamt;    // SRA
            4'b0110: result = a | b;                   // OR
            4'b0111: result = a & b;                   // AND
            default: result = 32'd0;
        endcase
    end

    assign zero = (result == 32'd0);

endmodule
