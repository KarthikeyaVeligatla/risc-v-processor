module processor(
    input clk,
    input reset,
    output [7:0] pc_monitor
);

// ── Wires ────────────────────────────────────────────────────────────────────
wire [31:0] pc_out;
reg  [31:0] next_pc;
wire [31:0] pc_plus4;
wire [31:0] branch_target;
wire [31:0] jalr_target;

wire [31:0] instruction;

wire [31:0] ReadData1;
wire [31:0] ReadData2;

wire [31:0] imm_out;
wire [31:0] alu_A;
wire [31:0] alu_B;

wire        branch, mem_read, mem_to_reg;
wire        mem_write, alu_src, reg_write;
wire        jump, jalr;
wire [1:0]  alu_op;
wire [2:0]  imm_src;
wire [3:0]  alu_ctrl;

wire [31:0] mem_data;
reg         take_branch;
wire [31:0] write_back;
wire [31:0] alu_result;
wire        zero;

// ── 1. Program Counter ───────────────────────────────────────────────────────
pc PC (
    .clk   (clk),
    .rst   (reset),
    .pc_in (next_pc),
    .pc_out(pc_out)
);

assign pc_plus4      = pc_out + 32'd4;
assign branch_target = pc_out + imm_out;
assign jalr_target   = (ReadData1 + imm_out) & 32'hFFFFFFFE;

// ── 2. Instruction Memory ────────────────────────────────────────────────────
imem IMEM (
    .addr (pc_out),
    .instr(instruction)
);

// ── 3. Control Unit ──────────────────────────────────────────────────────────
// ctrl_unit has NO imm_src output — derived from opcode below
ctrl_unit CU (
    .opcode    (instruction[6:0]),
    .branch    (branch),
    .mem_read  (mem_read),
    .mem_to_reg(mem_to_reg),
    .mem_write (mem_write),
    .alu_src   (alu_src),
    .reg_write (reg_write),
    .jump      (jump),
    .jalr      (jalr),
    .alu_op    (alu_op)
);

// ── 4. imm_src — derived from opcode (ctrl_unit does not provide this) ───────
assign imm_src =
    (instruction[6:0] == 7'b0000011) ? 3'b000 :  // LOAD   — I-type
    (instruction[6:0] == 7'b0010011) ? 3'b000 :  // ALU-I  — I-type
    (instruction[6:0] == 7'b1100111) ? 3'b000 :  // JALR   — I-type
    (instruction[6:0] == 7'b0100011) ? 3'b001 :  // STORE  — S-type
    (instruction[6:0] == 7'b1100011) ? 3'b010 :  // BRANCH — B-type
    (instruction[6:0] == 7'b0110111) ? 3'b011 :  // LUI    — U-type
    (instruction[6:0] == 7'b0010111) ? 3'b011 :  // AUIPC  — U-type
    (instruction[6:0] == 7'b1101111) ? 3'b100 :  // JAL    — J-type
                                       3'b000;

// ── 5. Immediate Generator ───────────────────────────────────────────────────
imm_gen IG (
    .instr  (instruction),
    .imm_src(imm_src),
    .imm_out(imm_out)
);
wire slow_clk;
// ── 6. Register File ─────────────────────────────────────────────────────────
register_file RF (
    .clk      (clk),
    .rst      (reset),
    .regwrite (reg_write),
    .rs1      (instruction[19:15]),
    .rs2      (instruction[24:20]),
    .rd       (instruction[11:7]),
    .WriteData(write_back),
    .ReadData1(ReadData1),
    .ReadData2(ReadData2)
);

// ── 7. Branch Decision ───────────────────────────────────────────────────────
// Decoupled from ALU: evaluate branch conditions directly on ReadData1 and ReadData2
wire rs_equal = (ReadData1 == ReadData2);
wire rs_less  = ($signed(ReadData1) < $signed(ReadData2));
wire rs_lessu = (ReadData1 < ReadData2);

always @(*) begin
    case (instruction[14:12])
        3'b000:  take_branch = rs_equal;   // BEQ
        3'b001:  take_branch = ~rs_equal;  // BNE
        3'b100:  take_branch = rs_less;    // BLT
        3'b101:  take_branch = ~rs_less;   // BGE
        3'b110:  take_branch = rs_lessu;   // BLTU
        3'b111:  take_branch = ~rs_lessu;  // BGEU
        default: take_branch = 1'b0;
    endcase
end

// ── 8. ALU Control ───────────────────────────────────────────────────────────
ALUControl AC (
    .alu_op  (alu_op),
    .opcode  (instruction[6:0]),
    .funct3  (instruction[14:12]),
    .funct7_5(instruction[30]),
    .alu_ctrl(alu_ctrl)
);

// ── 9. ALU Operand A Mux ─────────────────────────────────────────────────────
// LUI   → A = 0       so result = 0 + imm = upper-immediate
// AUIPC → A = PC      so result = PC + imm
// else  → A = rs1
assign alu_A =
    (instruction[6:0] == 7'b0110111) ? 32'd0  :  // LUI
    (instruction[6:0] == 7'b0010111) ? pc_out :  // AUIPC
    ReadData1;

// ── 10. ALU Operand B Mux ────────────────────────────────────────────────────
assign alu_B = alu_src ? imm_out : ReadData2;

// ── 11. ALU ──────────────────────────────────────────────────────────────────
alu ALU (
    .A       (alu_A),
    .B       (alu_B),
    .alu_ctrl(alu_ctrl),
    .result  (alu_result),
    .zero    (zero)
);

// ── 12. Write-back Mux ───────────────────────────────────────────────────────
// Late-arrival optimization: pc_plus4 and alu_result are ready early;
// mem_data arrives last from RAM, so it is the final 2:1 mux select.
wire [31:0] non_mem_wb = (jump | jalr) ? pc_plus4 : alu_result;
assign write_back      = mem_to_reg    ? mem_data : non_mem_wb;

// ── 13. Next-PC Mux ──────────────────────────────────────────────────────────
always @(*) begin
    if      (jalr)               next_pc = jalr_target;
    else if (jump)               next_pc = branch_target;
    else if (branch & take_branch) next_pc = branch_target;
    else                         next_pc = pc_plus4;
end

// ── 14. Data Memory ──────────────────────────────────────────────────────────
// Memory address for all RV32I loads/stores is R[rs1] + imm
// Calculating it directly bypasses ALU control, ALU muxes, and the ALU operation tree
wire [7:0] mem_addr = ReadData1[7:0] + imm_out[7:0];

data_mem DM (
    .clk       (clk),
    .mem_read  (mem_read),
    .mem_write (mem_write),
    .addr      (mem_addr),
    .write_data(ReadData2),
    .funct3    (instruction[14:12]),
    .read_data (mem_data)
);

reg [7:0] pc_monitor_reg;
always @(posedge clk) begin
    if (reset)
        pc_monitor_reg <= 8'b0;
    else
        pc_monitor_reg <= write_back[7:0];
end
assign pc_monitor = pc_monitor_reg;
/*
ila_2 ILA_INST (
    .clk(clk),
    .probe0(pc_out),
    .probe1(instruction),
    .probe2(alu_result),
    .probe3(write_back),
    .probe4(reg_write)
);
*/

clock_divider #(
    .CLK_FREQ(50_000_000),
    .PERIOD(10)
) clk_div (
    .clk(clk),
    .reset(reset),
    .slow_clk(slow_clk)
);
endmodule