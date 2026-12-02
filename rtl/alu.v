module alu(
    input  [31:0] A,
    input  [31:0] B,
    input  [3:0] alu_ctrl,
    output reg [31:0] result,
    output zero
);

    // ── 1. Unified 33-bit Adder / Subtractor / Comparator ───────────────────
    // is_sub is true for SUB (0001), SLT (1000), and SLTU (1001)
    wire is_sub = alu_ctrl[0] || (alu_ctrl == 4'b1000);
    wire [32:0] sum = {1'b0, A} + {1'b0, is_sub ? ~B : B} + {32'b0, is_sub};

    // Unsigned borrow: carry-out sum[32] is 1 if A >= B, 0 if A < B
    wire sltu = ~sum[32];
    // Signed overflow: V = (A[31] != B[31]) && (A[31] != sum[31])
    wire overflow = (A[31] ^ B[31]) & (A[31] ^ sum[31]);
    wire slt = sum[31] ^ overflow;

    // ── 2. Unified Reversible Barrel Shifter ────────────────────────────────
    // Reversal function for left shifts (SLL = rev(rev(A) >> B))
    function [31:0] rev32(input [31:0] in);
        integer k;
        begin
            for (k = 0; k < 32; k = k + 1)
                rev32[k] = in[31 - k];
        end
    endfunction

    wire is_sll = (alu_ctrl == 4'b0101);
    wire is_sra = (alu_ctrl == 4'b0111);
    wire [31:0] shift_in = is_sll ? rev32(A) : A;
    wire fill = is_sra & A[31];

    wire [31:0] s16 = B[4] ? {{16{fill}}, shift_in[31:16]} : shift_in;
    wire [31:0] s8  = B[3] ? {{8{fill}},  s16[31:8]}       : s16;
    wire [31:0] s4  = B[2] ? {{4{fill}},  s8[31:4]}        : s8;
    wire [31:0] s2  = B[1] ? {{2{fill}},  s4[31:2]}        : s4;
    wire [31:0] s1  = B[0] ? {fill,       s2[31:1]}        : s2;

    wire [31:0] shift_out = is_sll ? rev32(s1) : s1;

    // ── 3. Bitwise Logic ────────────────────────────────────────────────────
    wire [31:0] logic_res = (alu_ctrl[1:0] == 2'b10) ? (A & B) :
                            (alu_ctrl[1:0] == 2'b11) ? (A | B) : (A ^ B);

    // ── 4. Shallow Output Multiplexer ───────────────────────────────────────
    always @(*) begin
        case (alu_ctrl[3:2])
            2'b00: begin // 0000: ADD, 0001: SUB, 0010: AND, 0011: OR
                if (alu_ctrl[1])
                    result = logic_res;
                else
                    result = sum[31:0];
            end
            2'b01: begin // 0100: XOR, 0101: SLL, 0110: SRL, 0111: SRA
                if (alu_ctrl[1:0] == 2'b00)
                    result = logic_res; // XOR
                else
                    result = shift_out; // SLL, SRL, SRA
            end
            2'b10: begin // 1000: SLT, 1001: SLTU
                result = {31'b0, alu_ctrl[0] ? sltu : slt};
            end
            default: result = 32'b0;
        endcase
    end

    assign zero = (result == 32'b0);

endmodule