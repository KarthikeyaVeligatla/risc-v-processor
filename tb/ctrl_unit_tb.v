`timescale 1ns/1ps

module ctrl_unit_tb;

    reg [6:0] opcode;

    wire branch;
    wire mem_read;
    wire mem_to_reg;
    wire mem_write;
    wire alu_src;
    wire reg_write;
    wire jump;
    wire jalr;
    wire [1:0] alu_op;

    // Instantiate DUT
    ctrl_unit uut (
        .opcode(opcode),
        .branch(branch),
        .mem_read(mem_read),
        .mem_to_reg(mem_to_reg),
        .mem_write(mem_write),
        .alu_src(alu_src),
        .reg_write(reg_write),
        .jump(jump),
        .jalr(jalr),
        .alu_op(alu_op)
    );

    initial begin

        $display("---------------------------------------------------------------");
        $display(" Opcode    RW AS MR MW MTR BR JP JR ALUOP");
        $display("---------------------------------------------------------------");

        // R-Type
        opcode = 7'b0110011;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // I-Type ALU
        opcode = 7'b0010011;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // LOAD
        opcode = 7'b0000011;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // STORE
        opcode = 7'b0100011;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // BRANCH
        opcode = 7'b1100011;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // JAL
        opcode = 7'b1101111;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // JALR
        opcode = 7'b1100111;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // LUI
        opcode = 7'b0110111;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // AUIPC
        opcode = 7'b0010111;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        // Invalid Opcode
        opcode = 7'b1111111;
        #10;
        $display("%b   %b  %b  %b  %b   %b   %b  %b  %b   %b",
                  opcode, reg_write, alu_src, mem_read,
                  mem_write, mem_to_reg, branch,
                  jump, jalr, alu_op);

        $display("---------------------------------------------------------------");

        $finish;
    end

endmodule