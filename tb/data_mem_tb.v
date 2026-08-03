`timescale 1ns/1ps

module data_mem_tb;

reg clk;
reg mem_read;
reg mem_write;
reg [31:0] addr;
reg [31:0] write_data;
reg [2:0] funct3;

wire [31:0] read_data;

data_mem uut(
    .clk(clk),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .addr(addr),
    .write_data(write_data),
    .funct3(funct3),
    .read_data(read_data)
);

// Clock Generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    mem_read  = 0;
    mem_write = 0;
    addr = 0;
    write_data = 0;
    funct3 = 3'b010;

    //==========================
    // Test SW
    //==========================
    #2;
    mem_write = 1;
    funct3 = 3'b010;
    addr = 32'h00000000;
    write_data = 32'h12345678;

    #10;
    mem_write = 0;

    //==========================
    // Test LW
    //==========================
    mem_read = 1;
    funct3 = 3'b010;

    #10;

    //==========================
    // Test SB
    //==========================
    mem_read = 0;
    mem_write = 1;

    addr = 32'h00000001;
    funct3 = 3'b000;
    write_data = 32'h000000AA;

    #10;
    mem_write = 0;

    // Read full word
    mem_read = 1;
    funct3 = 3'b010;

    #10;

    //==========================
    // Test SH
    //==========================
    mem_read = 0;
    mem_write = 1;

    addr = 32'h00000002;
    funct3 = 3'b001;
    write_data = 32'h0000BBBB;

    #10;
    mem_write = 0;

    mem_read = 1;
    funct3 = 3'b010;

    #10;

    //==========================
    // LB
    //==========================
    funct3 = 3'b000;
    addr = 32'h00000001;

    #10;

    //==========================
    // LBU
    //==========================
    funct3 = 3'b100;

    #10;

    //==========================
    // LH
    //==========================
    funct3 = 3'b001;
    addr = 32'h00000002;

    #10;

    //==========================
    // LHU
    //==========================
    funct3 = 3'b101;

    #10;

    $finish;

end

initial begin
    $monitor(
    "Time=%0t clk=%b MR=%b MW=%b Addr=%h Funct3=%b Write=%h Read=%h",
    $time, clk, mem_read, mem_write, addr, funct3, write_data, read_data);
end

endmodule