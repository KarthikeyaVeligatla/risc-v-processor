module register_file(
    input clk,rst,
    input regwrite,
    input [4:0] rs1,rs2,rd,
    input [31:0] WriteData,
    output [31:0]ReadData1,ReadData2
);
reg [31:0] registers[31:0];

assign ReadData1 = (rs1 == 5'b0) ? 32'b0 : registers[rs1];
/*
assign read_data1 =
        (regwrite && (rd == rs1) && (rd != 0))
            ? write_data
            : ((rs1 == 0) ? 32'b0 : registers[rs1]);

*/
assign ReadData2 = (rs2 == 5'b0) ? 32'b0 : registers[rs2];
/*
assign read_data2 =
        (regwrite && (rd == rs2) && (rd != 0))
            ? write_data
            : ((rs2 == 0) ? 32'b0 : registers[rs2]);
*/
integer i=0;
always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 32; i = i + 1) begin
                registers[i] <= 32'b0;
            end
        end 
         else begin
        registers[0] <= 32'b0;

        if(regwrite && (rd != 0))
            registers[rd] <= WriteData;
        end
end
endmodule