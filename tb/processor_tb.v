`timescale 1ns/1ps

module processor_tb;

    reg clk;
    reg reset;

    // Instantiate DUT
    processor uut (
        .clk(clk),
        .reset(reset)
    );

    // Clock Generation (100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset Generation
    initial begin
        reset = 1;
        #20;
        reset = 0;
    end

    // Monitor important signals
    initial begin
        $display("--------------------------------------------------------------");
        $display("Time\tPC\t\tInstruction\t\tALU_Result");
        $display("--------------------------------------------------------------");

        $monitor("%0t\t%h\t%h\t%h",
                 $time,
                 uut.pc_out,
                 uut.instruction,
                 uut.alu_result);
    end

    // Dump waveform
    initial begin
        $dumpfile("processor.vcd");
        $dumpvars(0, processor_tb);
    end

    // Stop simulation
    initial begin
        #500;
        $display("Simulation Finished");
        $finish;
    end

endmodule