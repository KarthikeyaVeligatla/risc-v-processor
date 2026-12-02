module register_file(
    input clk,rst,
    input regwrite,
    input [4:0] rs1,rs2,rd,
    input [31:0] WriteData,
    output [31:0]ReadData1,ReadData2
);
    (* ram_style = "distributed" *) reg [31:0] registers [31:0];

    integer i;
    initial begin
        for(i = 0; i < 32; i = i + 1)
            registers[i] = 32'd0;
    end

    // x0 is permanently 0 since writes to rd==0 are blocked
    assign ReadData1 = registers[rs1];
    assign ReadData2 = registers[rs2];

    always @(posedge clk) begin
        if (regwrite && (rd != 5'd0)) begin
            registers[rd] <= WriteData;
        end
    end
endmodule