module data_mem(
    input clk,
    input mem_read,//enable read operation
    input mem_write,//enable write operation
    input [7:0] addr,//byte address [7:0] (64 words x 4 bytes = 256 bytes)
    input [31:0]write_data,//data to write
    input [2:0]funct3,//determines access size
    output reg [31:0]read_data//data read from mem
);
    (* ram_style = "distributed" *) reg [31:0] mem [0:63];

    wire [5:0] word_addr = addr[7:2];
    wire [1:0] byte_offset = addr[1:0];

    always @(posedge clk) begin
        if (mem_write) begin
            case(funct3)
                3'b000: // SB
                    mem[word_addr][byte_offset*8 +: 8] <= write_data[7:0];
                3'b001: // SH
                    mem[word_addr][byte_offset[1]*16 +: 16] <= write_data[15:0];
                3'b010: // SW
                    mem[word_addr] <= write_data;
            endcase
        end
    end

    wire [31:0] word_val = mem[word_addr];

    // Direct byte extraction
    wire [7:0] b = (byte_offset == 2'b00) ? word_val[7:0]   :
                   (byte_offset == 2'b01) ? word_val[15:8]  :
                   (byte_offset == 2'b10) ? word_val[23:16] : word_val[31:24];

    // Direct halfword extraction
    wire [15:0] h = byte_offset[1] ? word_val[31:16] : word_val[15:0];

    // Sign extension flags
    wire b_sign = ~funct3[2] & b[7];
    wire h_sign = ~funct3[2] & h[15];
    wire upper_fill = funct3[0] ? h_sign : b_sign;

    always @(*) begin
        read_data[7:0]   = (funct3[1:0] == 2'b10) ? word_val[7:0] : (funct3[0] ? h[7:0] : b);
        read_data[15:8]  = funct3[1] ? word_val[15:8] : (funct3[0] ? h[15:8] : {8{b_sign}});
        read_data[31:16] = funct3[1] ? word_val[31:16] : {16{upper_fill}};
    end
endmodule