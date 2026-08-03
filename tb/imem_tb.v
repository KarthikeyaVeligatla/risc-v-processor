`timescale 1ns/1ps

module imem_tb;

    reg  [31:0] addr;
    wire [31:0] instr;

    // Instantiate DUT
    imem uut (
        .addr(addr),
        .instr(instr)
    );

    initial begin

        // Address 0x00000000
        addr = 32'h00000000;
        #10;

        // Address 0x00000004
        addr = 32'h00000004;
        #10;

        // Address 0x00000008
        addr = 32'h00000008;
        #10;

        // Address 0x0000000C
        addr = 32'h0000000C;
        #10;

        // Address 0x00000010
        addr = 32'h00000010;
        #10;

        // Address 0x00000014
        addr = 32'h00000014;
        #10;

        $finish;

    end

    initial begin
        $monitor("Time=%0t | Address=%h | Instruction=%h",
                 $time, addr, instr);
    end

endmodule