.text
.globl _start

_start:

# =====================================
# TEST 1 : I-Type Instructions
# =====================================
addi x1, x0, 5
addi x2, x0, 10
addi x3, x0, -3
addi x4, x0, 0

# =====================================
# TEST 2 : R-Type ADD/SUB
# =====================================
add  x5, x1, x2
sub  x6, x2, x1
add  x7, x3, x2

# =====================================
# TEST 3 : Logical Operations
# =====================================
and  x8,  x1, x2
or   x9,  x1, x2
xor  x10, x1, x2

# =====================================
# TEST 4 : Shift Operations
# =====================================
sll  x11, x1, x1
srl  x12, x11, x1
sra  x13, x3, x1
slli x14, x1, 2
srli x15, x11, 3
srai x16, x3, 1

# =====================================
# TEST 5 : Set Less Than
# =====================================
slt   x17, x1, x2
slt   x18, x2, x1
sltu  x19, x4, x1
slti  x20, x1, 10
sltiu x21, x1, 3

# =====================================
# TEST 6 : Immediate Logical
# =====================================
andi x22, x2, 8
ori  x23, x1, 10
xori x24, x1, 15

# =====================================
# TEST 7 : LUI / AUIPC
# =====================================
lui   x25, 1
auipc x26, 0

# =====================================
# TEST 8 : STORE
# =====================================
sw x5, 0(x0)
sw x6, 4(x0)
sw x3, 8(x0)
sh x1, 12(x0)
sb x1, 14(x0)

# =====================================
# TEST 9 : LOAD
# =====================================
lw  x1, 0(x0)
lw  x2, 4(x0)
lw  x3, 8(x0)
lh  x4, 12(x0)
lb  x5, 14(x0)
lhu x6, 12(x0)
lbu x7, 14(x0)

# =====================================
# TEST 10 : Branches
# =====================================
addi x28, x0, 15

beq x1, x28, beq_pass
addi x29, x0, 99

beq_pass:
addi x29, x0, 1

bne x1, x2, bne_pass
addi x29, x0, 99

bne_pass:
addi x29, x0, 2

blt x2, x1, blt_pass
addi x29, x0, 99

blt_pass:
addi x29, x0, 3

bge x1, x2, bge_pass
addi x29, x0, 99

bge_pass:
addi x29, x0, 4

# =====================================
# TEST 11 : JAL
# =====================================
jal x30, jal_target

addi x29, x0, 99

jal_target:
addi x29, x0, 5

# =====================================
# TEST 12 : JALR
# =====================================
la   x31, jalr_target
jalr x30, x31, 0

addi x29, x0, 99

jalr_target:
addi x29, x0, 6

# =====================================
# END
# =====================================
end_loop:
beq x0, x0, end_loop