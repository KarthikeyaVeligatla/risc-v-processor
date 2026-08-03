`timescale 1ns/1ps

module alu_tb;

    reg  [31:0] A;
    reg  [31:0] B;
    reg  [3:0]  alu_ctrl;

    wire [31:0] result;
    wire zero;

    // Instantiate the ALU
    alu uut (
        .A(A),
        .B(B),
        .alu_ctrl(alu_ctrl),
        .result(result),
        .zero(zero)
    );

    initial begin

        // ADD
        A = 32'd15;
        B = 32'd10;
        alu_ctrl = 4'b0000;
        #10;

        // SUB
        A = 32'd15;
        B = 32'd10;
        alu_ctrl = 4'b0001;
        #10;

        // AND
        A = 32'hF0F0F0F0;
        B = 32'h0FF00FF0;
        alu_ctrl = 4'b0010;
        #10;

        // OR
        A = 32'hF0F0F0F0;
        B = 32'h0FF00FF0;
        alu_ctrl = 4'b0011;
        #10;

        // XOR
        A = 32'hAAAAAAAA;
        B = 32'h55555555;
        alu_ctrl = 4'b0100;
        #10;

        // SLL
        A = 32'd5;
        B = 32'd2;
        alu_ctrl = 4'b0101;
        #10;

        // SRL
        A = 32'd20;
        B = 32'd2;
        alu_ctrl = 4'b0110;
        #10;

        // SRA
        A = -32'd16;
        B = 32'd2;
        alu_ctrl = 4'b0111;
        #10;

        // SLT (Signed)
        A = -32'd5;
        B = 32'd3;
        alu_ctrl = 4'b1000;
        #10;

        // SLTU (Unsigned)
        A = 32'd5;
        B = 32'd10;
        alu_ctrl = 4'b1001;
        #10;

        // Zero Flag Test
        A = 32'd20;
        B = 32'd20;
        alu_ctrl = 4'b0001;   // 20 - 20 = 0
        #10;

        $finish;

    end

    initial begin
        $monitor("Time=%0t | ALUCtrl=%b | A=%d | B=%d | Result=%d (0x%h) | Zero=%b",
                  $time, alu_ctrl, A, B, result, result, zero);
    end

endmodule