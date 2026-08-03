module ctrl_unit(
    input [6:0]opcode,
    output reg branch,mem_read,mem_to_reg,mem_write,alu_src,reg_write,jump,jalr,
    output reg [1:0]alu_op
);
    always@(*)begin
        reg_write=1'b0;
        alu_src=1'b0;
        mem_write=1'b0;
        mem_read=1'b0;
        mem_to_reg=1'b0;
        branch=1'b0;
        jump=1'b0;
        jalr=1'b0;
        alu_op=2'b00;
        case(opcode)
            7'b0110011:begin//R-TYPE 
                reg_write=1'b1;
                alu_src=1'b0;
                mem_write=1'b0;
                mem_read=1'b0;
                mem_to_reg=1'b0;
                branch=1'b0;
                jump=1'b0;
                jalr=1'b0;
                alu_op=2'b10;
            end
            7'b0010011:begin//I-TYPE ALU
                reg_write=1'b1;
                alu_src=1'b1;
                mem_write=1'b0;
                mem_read=1'b0;
                mem_to_reg=1'b0;
                branch=1'b0;
                jump=1'b0;
                jalr=1'b0;
                alu_op=2'b10;
            end
            7'b0000011:begin//I-TYPE LOAD
                reg_write=1'b1;
                alu_src=1'b1;
                mem_write=1'b0;
                mem_read=1'b1;
                mem_to_reg=1'b1;
                branch=1'b0;
                jump=1'b0;
                jalr=1'b0;
                alu_op=2'b00;
            end
            7'b0100011:begin//S-TYPE STORE
                reg_write=1'b0;
                alu_src=1'b1;
                mem_write=1'b1;
                mem_read=1'b0;
                mem_to_reg=1'b0;
                branch=1'b0;
                jump=1'b0;
                jalr=1'b0;
                alu_op=2'b00;
            end
            7'b1100011:begin//B-TYPE BRANCH
                reg_write=1'b0;
                alu_src=1'b0;
                mem_write=1'b0;
                mem_read=1'b0;
                mem_to_reg=1'b0;
                branch=1'b1;
                jump=1'b0;
                jalr=1'b0;
                alu_op=2'b01;
            end
            7'b1101111:begin//J-TYPE JAL
                reg_write=1'b1;
                alu_src=1'b0;
                mem_write=1'b0;
                mem_read=1'b0;
                mem_to_reg=1'b0;
                branch=1'b0;
                jump=1'b1;
                jalr=1'b0;
                alu_op=2'b00;
            end
            7'b1100111:begin//I-TYPE JALR
                reg_write=1'b1;
                alu_src=1'b1;
                mem_write=1'b0;
                mem_read=1'b0;
                mem_to_reg=1'b0;
                branch=1'b0;
                jump=1'b0;
                jalr=1'b1;
                alu_op=2'b00;
            end
            7'b0110111:begin//U-TYPE LUI.
                reg_write=1'b1;
                alu_src=1'b1;
                mem_write=1'b0;
                mem_read=1'b0;
                mem_to_reg=1'b0;
                branch=1'b0;
                jump=1'b0;
                jalr=1'b0;
                alu_op=2'b11;
            end
            7'b0010111:begin//U-TYPE AUIPC
                reg_write=1'b1;
                alu_src=1'b1;
                mem_write=1'b0;
                mem_read=1'b0;
                mem_to_reg=1'b0;
                branch=1'b0;
                jump=1'b0;
                jalr=1'b0;
                alu_op=2'b11;
            end
        endcase
    end
endmodule