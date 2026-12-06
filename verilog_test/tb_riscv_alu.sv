`timescale 1ns / 1ps

module tb_riscv_alu;

    logic [31:0] a, b, result;
    logic [3:0]  alu_ctrl;
    logic        zero;

    riscv_alu dut (
        .a(a),
        .b(b),
        .alu_ctrl(alu_ctrl),
        .result(result),
        .zero(zero)
    );

    initial begin
        $dumpfile("alu_waves.vcd");
        $dumpvars(0, tb_riscv_alu);

        // 1. ADD: 15 + 10 = 25
        a = 32'd15; b = 32'd10; alu_ctrl = 4'b0000; #10;
        assert(result == 32'd25 && zero == 1'b0) else $error("ADD failed: got %0d", result);

        // 2. SUB: 20 - 20 = 0 (checks zero flag)
        a = 32'd20; b = 32'd20; alu_ctrl = 4'b1000; #10;
        assert(result == 32'd0 && zero == 1'b1) else $error("SUB/Zero failed");

        // 3. SLL: 1 << 33 (must mask to lower 5 bits -> 1 << 1 = 2)
        a = 32'd1; b = 32'd33; alu_ctrl = 4'b0001; #10;
        assert(result == 32'd2) else $error("SLL masking failed");

        // 4. SLT (Signed): -5 < 5 -> 1
        a = -32'sd5; b = 32'sd5; alu_ctrl = 4'b0010; #10;
        assert(result == 32'd1) else $error("SLT failed");

        // 5. SLTU (Unsigned): 0xFFFFFFFB < 5 -> 0
        a = -32'sd5; b = 32'sd5; alu_ctrl = 4'b0011; #10;
        assert(result == 32'd0) else $error("SLTU failed");

        // 6. XOR
        a = 32'hF0F0_0000; b = 32'hFFFF_0000; alu_ctrl = 4'b0100; #10;
        assert(result == 32'h0F0F_0000) else $error("XOR failed");

        // 7. SRL (Logical Right Shift): 0x80000000 >> 1 = 0x40000000
        a = 32'h8000_0000; b = 32'd1; alu_ctrl = 4'b0101; #10;
        assert(result == 32'h4000_0000) else $error("SRL failed");

        // 8. SRA (Arithmetic Right Shift): -16 >>> 2 = -4
        a = -32'sd16; b = 32'd2; alu_ctrl = 4'b1101; #10;
        assert($signed(result) == -32'sd4) else $error("SRA failed");

        // 9. OR & 10. AND
        a = 32'h0000_00F0; b = 32'h0000_000F; alu_ctrl = 4'b0110; #10;
        assert(result == 32'h0000_00FF) else $error("OR failed");

        a = 32'h0000_00FF; b = 32'h0000_000F; alu_ctrl = 4'b0111; #10;
        assert(result == 32'h0000_000F) else $error("AND failed");

        $display("SUCCESS: All 10 RV32I ALU operations passed!");
        $finish;
    end

endmodule