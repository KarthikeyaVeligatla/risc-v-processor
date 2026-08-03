module data_mem(
    input clk,
    input mem_read,//enable read operation
    input mem_write,//enable write operation
    input [31:0] addr,//byte address from alu result
    input [31:0]write_data,//data to write
    input [2:0]funct3,//determines access size
    output reg [31:0]read_data//data read from mem
);
    reg [31:0]mem[0:255];
    always @(posedge clk) begin
        if (mem_write) begin
            case(funct3)
                3'b000: // SB
                    mem[addr[31:2]][addr[1:0]*8 +: 8] <= write_data[7:0];
                3'b001: // SH
                    mem[addr[31:2]][addr[1]*16 +: 16] <= write_data[15:0];
                3'b010: // SW
                    mem[addr[31:2]] <= write_data;
            endcase
        end
    end
    always @(*) begin
        if (mem_read) begin
            case(funct3)
                3'b000: read_data = {{24{mem[addr[31:2]][addr[1:0]*8+7]}}, 
                                      mem[addr[31:2]][addr[1:0]*8 +: 8]}; // LB
                3'b001: read_data = {{16{mem[addr[31:2]][addr[1]*16+15]}}, 
                                      mem[addr[31:2]][addr[1]*16 +: 16]}; // LH
                3'b010: read_data = mem[addr[31:2]]; // LW
                3'b100: read_data = {24'b0, mem[addr[31:2]][addr[1:0]*8 +: 8]}; // LBU
                3'b101: read_data = {16'b0, mem[addr[31:2]][addr[1]*16 +: 16]}; // LHU
                default: read_data = 32'b0;
            endcase
        end else read_data = 32'b0;
    end
endmodule