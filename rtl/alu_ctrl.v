module ALUControl (
    input  [1:0] alu_op,
    input  [6:0] opcode,
    input  [2:0] funct3,
    input        funct7_5,      // instruction[30]
    output reg [3:0] alu_ctrl
);

    // Instruction type detection
    wire is_rtype = (opcode == 7'b0110011);
    wire is_itype = (opcode == 7'b0010011);

    always @(*) begin

        case (alu_op)

            // LOAD / STORE
            2'b00:
                alu_ctrl = 4'b0000;      // ADD

            // BRANCH
            2'b01:
                alu_ctrl = 4'b0001;      // SUB

            // LUI / AUIPC
            2'b11:
                alu_ctrl = 4'b0000;      // ADD

            // R-type / I-type ALU instructions
            2'b10:
            begin
                case (funct3)

                    // ADD / SUB / ADDI
                    3'b000:
                    begin
                        if (is_rtype)
                            alu_ctrl = funct7_5 ? 4'b0001 : 4'b0000;
                        else if (is_itype)
                            alu_ctrl = 4'b0000;
                        else
                            alu_ctrl = 4'b0000;
                    end

                    // SLL / SLLI
                    3'b001:
                        alu_ctrl = 4'b0101;

                    // SLT / SLTI
                    3'b010:
                        alu_ctrl = 4'b1000;

                    // SLTU / SLTIU
                    3'b011:
                        alu_ctrl = 4'b1001;

                    // XOR / XORI
                    3'b100:
                        alu_ctrl = 4'b0100;

                    // SRL/SRLI or SRA/SRAI
                    3'b101:
                        alu_ctrl = funct7_5 ? 4'b0111 : 4'b0110;

                    // OR / ORI
                    3'b110:
                        alu_ctrl = 4'b0011;

                    // AND / ANDI
                    3'b111:
                        alu_ctrl = 4'b0010;

                    default:
                        alu_ctrl = 4'b0000;

                endcase
            end

            default:
                alu_ctrl = 4'b0000;

        endcase

    end

endmodule