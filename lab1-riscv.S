.data
# -------------------------------------- TODO: FILL IN YOUR FILE PATH !!! -------------------------------------------
read_path:
        #.string "/home/your_name/lab1/sample/data.in"
	.string "/home/student/lab1/sample/data.in"
write_path:
        #.string "/home/your_name/lab1/sample/data.out"
	.string "/home/student/lab1/sample/data.1"
# ------------------------------------------------------------------------------------------------------------------
X:
        .zero   1024

# Y is available for implementations that are not fully in-place. 
# If your code operates fully in-place, you can ignore or remove the Y array.
Y:
	.zero	1024

N:
        .zero   4
        
# expTable is stored same as C code
# Notice the second half is all zero!
expTable:
        .word	8192
        .word	0
        .word	8182
        .word	-401
        .word	8152
        .word	-802
        .word	8103
        .word	-1202
        .word	8034
        .word	-1598
        .word	7946
        .word	-1990
        .word	7839
        .word	-2378
        .word	7713
        .word	-2759
        .word	7568
        .word	-3134
        .word	7405
        .word	-3502
        .word	7224
        .word	-3861
        .word	7026
        .word	-4211
        .word	6811
        .word	-4551
        .word	6579
        .word	-4879
        .word	6332
        .word	-5196
        .word	6069
        .word	-5501
        .word	5792
        .word	-5792
        .word	5501
        .word	-6069
        .word	5196
        .word	-6332
        .word	4879
        .word	-6579
        .word	4551
        .word	-6811
        .word	4211
        .word	-7026
        .word	3861
        .word	-7224
        .word	3502
        .word	-7405
        .word	3134
        .word	-7568
        .word	2759
        .word	-7713
        .word	2378
        .word	-7839
        .word	1990
        .word	-7946
        .word	1598
        .word	-8034
        .word	1202
        .word	-8103
        .word	802
        .word	-8152
        .word	401
        .word	-8182
        .word	0
        .word	-8192
        .word	-401
        .word	-8182
        .word	-802
        .word	-8152
        .word	-1202
        .word	-8103
        .word	-1598
        .word	-8034
        .word	-1990
        .word	-7946
        .word	-2378
        .word	-7839
        .word	-2759
        .word	-7713
        .word	-3134
        .word	-7568
        .word	-3502
        .word	-7405
        .word	-3861
        .word	-7224
        .word	-4211
        .word	-7026
        .word	-4551
        .word	-6811
        .word	-4879
        .word	-6579
        .word	-5196
        .word	-6332
        .word	-5501
        .word	-6069
        .word	-5792
        .word	-5792
        .word	-6069
        .word	-5501
        .word	-6332
        .word	-5196
        .word	-6579
        .word	-4879
        .word	-6811
        .word	-4551
        .word	-7026
        .word	-4211
        .word	-7224
        .word	-3861
        .word	-7405
        .word	-3502
        .word	-7568
        .word	-3134
        .word	-7713
        .word	-2759
        .word	-7839
        .word	-2378
        .word	-7946
        .word	-1990
        .word	-8034
        .word	-1598
        .word	-8103
        .word	-1202
        .word	-8152
        .word	-802
        .word	-8182
        .word	-401
        .zero	512


.text
main:
        addi    sp,sp,-16
        sw      ra,12(sp)
        jal     data_input
        jal     dft_transform_impl
        jal     data_output
        lw      ra,12(sp)
        li      a0,0
        li a7, 10
        ecall
        addi    sp,sp,16
        jr      ra


_printf_num:
# DO NOT MODIFY THIS!!!
        li a7, 1
        ecall 
        ret


_printf_char:
# DO NOT MODIFY THIS!!!
        li a7, 11
        ecall 
        ret


_read_int:
# DO NOT MODIFY THIS!!!
        mv      a5,a1
        mv      a4,a2
        li a7, 1024
        li a1, 0
        ecall
        mv t3, a0
        li a7, 65
        mv a1, a5
        mv a2, a4
        ecall
        li a7, 57
        mv a0, t3
        ecall
        ret


_write_int:
# DO NOT MODIFY THIS!!! 
        mv a5, a1
        mv a4, a2
        li a7, 1024
        li a1, 1
        ecall
        mv t3, a0
        li a7, 66
        mv a1, a5
        mv a2, a4
        ecall
        li a7, 57
        mv a0, t3
        ecall
        ret 


dft_transform_impl:

# Save the number N, the address of X, the address of expTable to s0, s11, and s8, respsectively.
        lw      s0, N
        la      s11, X
        la      s8, expTable

# Reverse Permutation
# s0 = N, t0 = i, s1 = j
        li      t0, 0
L1:     li      s1, 0
        srai    t1, s0, 1
        li      t2, 0
L2:     and     t3, t0, t1
        slt     t3, zero, t3
        sll     t3, t3, t2
        or      s1, s1, t3
        srai    t1, t1, 1
        addi    t2, t2, 1
        bne     t1, zero, L2
        bge     t0, s1, L4
        slli    t1, t0, 3
        add     t1, t1, s11
        slli    t3, s1, 3
        add     t3, t3, s11
        lw      s2, 0(t1)
        lw      s3, 4(t1)
        lw      s4, 0(t3)
        lw      s5, 4(t3)
        sw      s2, 0(t3)
        sw      s3, 4(t3)
        sw      s4, 0(t1)
        sw      s5, 4(t1)
L4:     addi    t0, t0, 1
        bne     t0, s0, L1

# Fast Fourier Transform Implementation
# s0 = N, t0 = i, t1 = j, t2 = k, t3 = l, t4 = m
        li      t0, 1
        li      t3, 64
L11:    li      t1, 0
L12:    li      t2, 0
        li      t4, 0   
# Load X[i + j + k] and expTable[m] to (a1, a2) and (a3, a4)
# s1 = (j + k) << 3, s2 = (i + j + k) << 3
L13:    add     s1, t1, t2
        add     s2, s1, t0      
        slli    s1, s1, 3
        add     s1, s1, s11
        slli    s2, s2, 3
        add     s2, s2, s11
        slli    s5, t4, 3
        add     s5, s5, s8
        lw      a1, 0(s2)
        lw      a2, 4(s2)
        lw      a3, 0(s5)
        lw      a4, 4(s5)
# Calculate (a5, a6) = t
        mul     a5, a1, a3
        mul     t5, a2, a4
        sub     a5, a5, t5
        srai    a5, a5, 13
        mul     a6, a1, a4
        mul     t5, a2, a3
        add     a6, a6, t5
        srai    a6, a6, 13
# Load X[j + k] to (s9, s10)
        lw      s9, 0(s1)
        lw      s10, 4(s1)
# Update X[i + j + k] and X[j + k]
        sub     a1, s9, a5
        sub     a2, s10, a6
        add     s9, s9, a5
        add     s10, s10, a6
# Save X[i + j + k] and X[j + k] back
        sw      a1, 0(s2)
        sw      a2, 4(s2)
        sw      s9, 0(s1)
        sw      s10, 4(s1)
# Close the loops
        addi    t2, t2, 1
        add     t4, t4, t3
        bne     t2, t0, L13
        add     t1, t1, t0
        add     t1, t1, t0
        bne     t1, s0, L12
        slli    t0, t0, 1
        srai    t3, t3, 1
        bne     t0, s0, L11

# The function returns
        ret


# DATA_OUTPUT
data_output:
# DO NOT MODIFY THIS!!!
    addi sp,sp,-4
    sw ra,0(sp)

    la a0, write_path
    li a7, 1024
    li a1, 1
    ecall

    mv t3, a0

	lw t0, N
	la t2, X
	addi t4, zero, 0
OUTPUT_ONE_LINE:
	mv a0, t3
	mv a1, t2
	li a2, 2
	li a7, 66
	ecall
	addi t2, t2, 8
	addi t4, t4, 1
	blt t4, t0, OUTPUT_ONE_LINE

    mv a0, t3
    li a7, 57
    ecall
    lw ra,0(sp)
    addi sp,sp,4
    jr ra
# DATA_OUTPUT_END

# DATA_INPUT
data_input:
# DO NOT MODIFY THIS!!!
    addi sp,sp,-4
    sw ra, 0(sp)

    li a7, 1024
    li a1, 0
    la a0, read_path
    ecall
    
    mv t3, a0
    li a7, 65
    la a1, N
    li a2, 1
    ecall

    li a7, 65
    mv a0, t3
    la a1, X
    li a2, 256
    ecall

    mv a0, t3
    li a7, 57
    ecall
    lw ra, 0(sp)
    addi sp, sp, 4
    mv a0, t4
    mv a1, t5
    jr ra
# DATA_INPUT_END