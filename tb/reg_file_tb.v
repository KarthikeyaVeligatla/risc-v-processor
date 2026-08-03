`timescale 1ns/1ps

module register_file_tb;

    reg clk;
    reg rst;
    reg regwrite;
    reg [4:0] rs1, rs2, rd;
    reg [31:0] WriteData;

    wire [31:0] ReadData1;
    wire [31:0] ReadData2;

    // DUT
    register_file dut (
        .clk(clk),
        .rst(rst),
        .regwrite(regwrite),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .WriteData(WriteData),
        .ReadData1(ReadData1),
        .ReadData2(ReadData2)
    );

    // Clock Generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        $dumpfile("register_file.vcd");
        $dumpvars(0, register_file_tb);

        // Initialize
        rst       = 0;
        regwrite  = 0;
        rs1       = 0;
        rs2       = 0;
        rd        = 0;
        WriteData = 0;

        // Apply Reset
        #12;
        rst = 1;

        //--------------------------------------------------
        // Write 100 to x1
        //--------------------------------------------------
        @(posedge clk);
        regwrite  = 1;
        rd        = 5'd1;
        WriteData = 32'd100;

        @(posedge clk);

        //--------------------------------------------------
        // Write 200 to x2
        //--------------------------------------------------
        rd        = 5'd2;
        WriteData = 32'd200;

        @(posedge clk);

        //--------------------------------------------------
        // Disable write and read x1,x2
        //--------------------------------------------------
        regwrite = 0;

        rs1 = 5'd1;
        rs2 = 5'd2;

        #2;

        $display("x1 = %d", ReadData1);
        $display("x2 = %d", ReadData2);

        //--------------------------------------------------
        // Try writing to x0
        //--------------------------------------------------
        @(posedge clk);
        regwrite  = 1;
        rd        = 5'd0;
        WriteData = 32'd999;

        @(posedge clk);

        regwrite = 0;
        rs1 = 5'd0;

        #2;

        $display("x0 = %d (should be 0)", ReadData1);

        //--------------------------------------------------
        // Read x1 and x2 again
        //--------------------------------------------------
        rs1 = 5'd1;
        rs2 = 5'd2;

        #2;

        $display("x1 = %d", ReadData1);
        $display("x2 = %d", ReadData2);

        //--------------------------------------------------
        // Finish
        //--------------------------------------------------
        #20;
        $finish;
    end

endmodule