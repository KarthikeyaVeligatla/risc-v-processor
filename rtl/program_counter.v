module pc(
    input clk,rst,
    input [31:0] pc_in,
    (* max_fanout = 20 *) output reg [31:0] pc_out
);
    always@(posedge clk)begin
        if(rst)begin
            pc_out<=32'b0;
        end else begin
            pc_out<={pc_in[31:2], 2'b00};
        end
    end
endmodule