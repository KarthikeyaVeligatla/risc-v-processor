`timescale 1ns/1ps

module imm_gen_tb;

    reg  [31:0] instr;
    reg  [2:0]  imm_src;
    wire [31:0] imm_out;

    // DUT
    imm_gen dut (
        .instr(instr),
        .imm_src(imm_src),
        .imm_out(imm_out)
    );

    initial begin

        $dumpfile("imm_gen.vcd");
        $dumpvars(0, imm_gen_tb);

        //------------------------------------------------
        // I-Type Immediate
        // imm = 100 decimal = 0x64
        //------------------------------------------------
        instr   = 32'h06400000;
        imm_src = 3'b000;
        #10;
        $display("I-Type : imm_out = %0d (0x%h)", $signed(imm_out), imm_out);

        //------------------------------------------------
        // I-Type Negative Immediate
        // imm = -1
        //------------------------------------------------
        instr   = 32'hFFF00000;
        imm_src = 3'b000;
        #10;
        $display("I-Type Neg : imm_out = %0d (0x%h)", $signed(imm_out), imm_out);

        //------------------------------------------------
        // S-Type Immediate
        // imm = 20
        //------------------------------------------------
        instr   = 32'h00000A00;
        instr[31:25] = 7'b0000000;
        instr[11:7]  = 5'b10100;
        imm_src = 3'b001;
        #10;
        $display("S-Type : imm_out = %0d (0x%h)", $signed(imm_out), imm_out);

        //------------------------------------------------
        // B-Type Immediate
        // Branch offset = 16
        //------------------------------------------------
        instr = 32'b0;
        instr[11:8]  = 4'b1000;
        instr[30:25] = 6'b000000;
        instr[7]     = 1'b0;
        instr[31]    = 1'b0;
        imm_src = 3'b010;
        #10;
        $display("B-Type : imm_out = %0d (0x%h)", $signed(imm_out), imm_out);

        //------------------------------------------------
        // U-Type Immediate
        //------------------------------------------------
        instr   = 32'h12345000;
        imm_src = 3'b011;
        #10;
        $display("U-Type : imm_out = 0x%h", imm_out);

        //------------------------------------------------
        // J-Type Immediate
        // Jump offset = 32
        //------------------------------------------------
        instr = 32'b0;
        instr[30:21] = 10'b0000010000;
        instr[20]    = 1'b0;
        instr[19:12] = 8'b0;
        instr[31]    = 1'b0;
        imm_src = 3'b100;
        #10;
        $display("J-Type : imm_out = %0d (0x%h)", $signed(imm_out), imm_out);

        //------------------------------------------------
        // Default Case
        //------------------------------------------------
        imm_src = 3'b111;
        #10;
        $display("Default : imm_out = %0d", imm_out);

        #10;
        $finish;
    end

endmodule