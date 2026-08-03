module imm_gen(
    input [31:0]instr,
    input [2:0] imm_src,
    output reg [31:0] imm_out
);
always @(*)begin
    case(imm_src)
        //I-type
        3'b000:begin
            imm_out={{20{instr[31]}},instr[31:20]};
        end
        //S-type
        3'b001:begin
        imm_out={{20{instr[31]}},instr[31:25],instr[11:7]};
        end
        //B-type
        3'b010:begin
        imm_out={{19{instr[31]}},instr[31],instr[7],instr[30:25],instr[11:8],1'b0};
        end
        //U-type
        3'b011:begin
        imm_out={instr[31:12],12'b0};
        end
        //J-type
        3'b100:begin
        imm_out={{11{instr[31]}},instr[31],instr[19:12],instr[20],instr[30:21],1'b0};
        end
        default:imm_out=32'b0;
    endcase
end
endmodule