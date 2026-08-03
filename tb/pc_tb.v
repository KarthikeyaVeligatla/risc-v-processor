`timescale 1ns/1ps

module pc_tb;

reg clk;
reg rst;
reg [31:0] pc_in;
wire [31:0] pc_out;

pc uut (
    .clk(clk),
    .rst(rst),
    .pc_in(pc_in),
    .pc_out(pc_out)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Stimulus
initial begin
    rst = 1;
    pc_in = 32'h00000000;

    #10;
    rst = 0;

    pc_in = 32'h00000004;
    #10;

    pc_in = 32'h00000008;
    #10;

    pc_in = 32'h0000000C;
    #10;

    rst = 1;
    #10;

    rst = 0;
    pc_in = 32'h00000010;
    #10;

    $finish;
end

endmodule