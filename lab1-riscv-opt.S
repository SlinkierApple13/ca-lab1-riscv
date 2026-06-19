.data
# -------------------------------------- TODO: FILL IN YOUR FILE PATH !!! -------------------------------------------
read_path:
        #.string "/home/your_name/lab1/sample/data.in"
	.string "/home/student/lab1/sample/data.in"
write_path:
        #.string "/home/your_name/lab1/sample/data.out"
	.string "/home/student/lab1/sample/data.out"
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
        
        addi    sp, sp, -16
        sw      ra, 12(sp)

        lw      s0, N
        la      s11, X



# Fast Fourier Transform Implementation

        li      t0, 128
        bne     s0, t0, simple
        la      s10, expTable
        j       N_128_impl

# Implementation 0: Stage 0--2, assuming that N = 128
stage_0_2_ker:

# &X0 in t0
# X0 -- X7 saved in
# (s1, s2), (s3, s4), (s5, s6), (s8, s9)
# (a2, a3), (a4, a5), (a6, a7), (t2, t3)

        lw      s1, 0(t0)
        lw      s2, 4(t0)
        lw      s3, 8(t0)
        lw      s4, 12(t0)
        lw      s5, 16(t0)
        lw      s6, 20(t0)
        lw      s8, 24(t0)
        lw      s9, 28(t0)
        lw      a2, 32(t0)
        lw      a3, 36(t0)
        lw      a4, 40(t0)
        lw      a5, 44(t0)
        lw      a6, 48(t0)
        lw      a7, 52(t0)
        lw      t2, 56(t0)
        lw      t3, 60(t0)

# Stage 0: twiddle factor(0) = 1 + 0i

        mv      t4, s3
        mv      t5, s4
        sub     s3, s1, s3
        sub     s4, s2, s4
        add     s1, s1, t4
        add     s2, s2, t5

        mv      t4, s8
        mv      t5, s9
        sub     s8, s5, s8
        sub     s9, s6, s9
        add     s5, s5, t4
        add     s6, s6, t5
        
        mv      t4, a4
        mv      t5, a5
        sub     a4, a2, a4
        sub     a5, a3, a5
        add     a2, a2, t4
        add     a3, a3, t5
        
        mv      t4, t2
        mv      t5, t3
        sub     t2, a6, t2
        sub     t3, a7, t3
        add     a6, a6, t4
        add     a7, a7, t5

# Stage 1: twiddle factor(0) = 1 + 0i, twiddle_factor(64) = 0 - 1i

        mv      t4, s5
        mv      t5, s6
        sub     s5, s1, s5
        sub     s6, s2, s6
        add     s1, s1, t4
        add     s2, s2, t5

        mv      t4, a6
        mv      t5, a7
        sub     a6, a2, a6
        sub     a7, a3, a7
        add     a2, a2, t4
        add     a3, a3, t5

        mv      t4, s8
        mv      t5, s9
        sub     s8, s3, s9
        add     s9, s4, t4
        add     s3, s3, t5
        sub     s4, s4, t4
        
        mv      t4, t2
        mv      t5, t3
        sub     t2, a4, t3
        add     t3, a5, t4
        add     a4, a4, t5
        sub     a5, a5, t4
        
# Stage 2: (0) = 1 + 0i, (32) = (5793, -5793), (64) = 0 - 1i, (96) = (-5793, -5793)
        
        li      s0, 5793

        mv      t4, a2
        mv      t5, a3
        sub     a2, s1, a2
        sub     a3, s2, a3
        add     s1, s1, t4
        add     s2, s2, t5

        mv      t4, a6
        mv      t5, a7
        sub     a6, s5, a7
        add     a7, s6, t4
        add     s5, s5, t5
        sub     s6, s6, t4

        add     t4, a4, a5
        sub     t5, a5, a4
        mul     t4, t4, s0
        mul     t5, t5, s0
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5

        sub     t4, t2, t3
        add     t5, t2, t3
        mul     t4, t4, s0
        mul     t5, t5, s0
        srai    t4, t4, 13
        srai    t5, t5, 13
        add     t2, s8, t4
        add     t3, s9, t5
        sub     s8, s8, t4
        sub     s9, s9, t5

# Save back

        sw      s1, 0(t0)
        sw      s2, 4(t0)
        sw      s3, 8(t0)
        sw      s4, 12(t0)
        sw      s5, 16(t0)
        sw      s6, 20(t0)
        sw      s8, 24(t0)
        sw      s9, 28(t0)
        sw      a2, 32(t0)
        sw      a3, 36(t0)
        sw      a4, 40(t0)
        sw      a5, 44(t0)
        sw      a6, 48(t0)
        sw      a7, 52(t0)
        sw      t2, 56(t0)
        sw      t3, 60(t0)

        jr      ra

# Implementation 1: Stage 3--5, assuming that N = 128
stage_3_5_ker:

# &X0 in t0; offset in s0
# X0 -- X7 saved in
# (s1, s2), (s3, s4), (s5, s6), (s8, s9)
# (a2, a3), (a4, a5), (a6, a7), (t2, t3)

        lw      s1, 0(t0)
        lw      s2, 4(t0)
        lw      s3, 64(t0)
        lw      s4, 68(t0)
        lw      s5, 128(t0)
        lw      s6, 132(t0)
        lw      s8, 192(t0)
        lw      s9, 196(t0)
        lw      a2, 256(t0)
        lw      a3, 260(t0)
        lw      a4, 320(t0)
        lw      a5, 324(t0)
        lw      a6, 384(t0)
        lw      a7, 388(t0)
        lw      t2, 448(t0)
        lw      t3, 452(t0)

# Stage 3: expOffset = s7 = (s0 << 6) + &(X)

        slli    s7, s0, 6
        add     s7, s7, s10

        lw      a0, 0(s7)
        lw      a1, 4(s7)

        mul     t4, s3, a0
        mul     t5, s4, a1
        sub     t4, t4, t5
        mul     t5, s3, a1
        mul     t6, s4, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     s3, s1, t4
        sub     s4, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        
        mul     t4, s8, a0
        mul     t5, s9, a1
        sub     t4, t4, t5
        mul     t5, s8, a1
        mul     t6, s9, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     s8, s5, t4
        sub     s9, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        
        mul     t4, a4, a0
        mul     t5, a5, a1
        sub     t4, t4, t5
        mul     t5, a4, a1
        mul     t6, a5, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, a2, t4
        sub     a5, a3, t5
        add     a2, a2, t4
        add     a3, a3, t5
        
        mul     t4, t2, a0
        mul     t5, t3, a1
        sub     t4, t4, t5
        mul     t5, t2, a1
        mul     t6, t3, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, a6, t4
        sub     t3, a7, t5
        add     a6, a6, t4
        add     a7, a7, t5

# Stage 4: expOffset = s7 = (s0 << 5) + &(X)

        slli    s7, s0, 5
        add     s7, s7, s10

        lw      a0, 0(s7)
        lw      a1, 4(s7)

        mul     t4, s5, a0
        mul     t5, s6, a1
        sub     t4, t4, t5
        mul     t5, s5, a1
        mul     t6, s6, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     s5, s1, t4
        sub     s6, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5

        mul     t4, a6, a0
        mul     t5, a7, a1
        sub     t4, t4, t5
        mul     t5, a6, a1
        mul     t6, a7, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, a2, t4
        sub     a7, a3, t5
        add     a2, a2, t4
        add     a3, a3, t5

        lw      a0, 256(s7)
        lw      a1, 260(s7)

        mul     t4, s8, a0
        mul     t5, s9, a1
        sub     t4, t4, t5
        mul     t5, s8, a1
        mul     t6, s9, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     s8, s3, t4
        sub     s9, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5

        mul     t4, t2, a0
        mul     t5, t3, a1
        sub     t4, t4, t5
        mul     t5, t2, a1
        mul     t6, t3, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, a4, t4
        sub     t3, a5, t5
        add     a4, a4, t4
        add     a5, a5, t5

# Stage 5: expOffset = s7 = (s0 << 4) + &(X)

        slli    s7, s0, 4
        add     s7, s7, s10

        lw      a0, 0(s7)
        lw      a1, 4(s7)

        mul     t4, a2, a0
        mul     t5, a3, a1
        sub     t4, t4, t5
        mul     t5, a2, a1
        mul     t6, a3, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5

        lw      a0, 128(s7)
        lw      a1, 132(s7)

        mul     t4, a4, a0
        mul     t5, a5, a1
        sub     t4, t4, t5
        mul     t5, a4, a1
        mul     t6, a5, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5

        lw      a0, 256(s7)
        lw      a1, 260(s7)

        mul     t4, a6, a0
        mul     t5, a7, a1
        sub     t4, t4, t5
        mul     t5, a6, a1
        mul     t6, a7, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5

        lw      a0, 384(s7)
        lw      a1, 388(s7)

        mul     t4, t2, a0
        mul     t5, t3, a1
        sub     t4, t4, t5
        mul     t5, t2, a1
        mul     t6, t3, a0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5

# Save back 

        sw      s1, 0(t0)
        sw      s2, 4(t0)
        sw      s3, 64(t0)
        sw      s4, 68(t0)
        sw      s5, 128(t0)
        sw      s6, 132(t0)
        sw      s8, 192(t0)
        sw      s9, 196(t0)
        sw      a2, 256(t0)
        sw      a3, 260(t0)
        sw      a4, 320(t0)
        sw      a5, 324(t0)
        sw      a6, 384(t0)
        sw      a7, 388(t0)
        sw      t2, 448(t0)
        sw      t3, 452(t0)

        jr      ra


# Implementation for N = 128
N_128_impl:

# Reverse Permutation

        lw      t1, 8(s11)
        lw      t2, 12(s11)
        lw      t3, 512(s11)
        lw      t4, 516(s11)
        sw      t1, 512(s11)
        sw      t2, 516(s11)
        sw      t3, 8(s11)
        sw      t4, 12(s11)
        lw      t1, 16(s11)
        lw      t2, 20(s11)
        lw      t3, 256(s11)
        lw      t4, 260(s11)
        sw      t1, 256(s11)
        sw      t2, 260(s11)
        sw      t3, 16(s11)
        sw      t4, 20(s11)
        lw      t1, 24(s11)
        lw      t2, 28(s11)
        lw      t3, 768(s11)
        lw      t4, 772(s11)
        sw      t1, 768(s11)
        sw      t2, 772(s11)
        sw      t3, 24(s11)
        sw      t4, 28(s11)
        lw      t1, 32(s11)
        lw      t2, 36(s11)
        lw      t3, 128(s11)
        lw      t4, 132(s11)
        sw      t1, 128(s11)
        sw      t2, 132(s11)
        sw      t3, 32(s11)
        sw      t4, 36(s11)
        lw      t1, 40(s11)
        lw      t2, 44(s11)
        lw      t3, 640(s11)
        lw      t4, 644(s11)
        sw      t1, 640(s11)
        sw      t2, 644(s11)
        sw      t3, 40(s11)
        sw      t4, 44(s11)
        lw      t1, 48(s11)
        lw      t2, 52(s11)
        lw      t3, 384(s11)
        lw      t4, 388(s11)
        sw      t1, 384(s11)
        sw      t2, 388(s11)
        sw      t3, 48(s11)
        sw      t4, 52(s11)
        lw      t1, 56(s11)
        lw      t2, 60(s11)
        lw      t3, 896(s11)
        lw      t4, 900(s11)
        sw      t1, 896(s11)
        sw      t2, 900(s11)
        sw      t3, 56(s11)
        sw      t4, 60(s11)
        lw      t1, 72(s11)
        lw      t2, 76(s11)
        lw      t3, 576(s11)
        lw      t4, 580(s11)
        sw      t1, 576(s11)
        sw      t2, 580(s11)
        sw      t3, 72(s11)
        sw      t4, 76(s11)
        lw      t1, 80(s11)
        lw      t2, 84(s11)
        lw      t3, 320(s11)
        lw      t4, 324(s11)
        sw      t1, 320(s11)
        sw      t2, 324(s11)
        sw      t3, 80(s11)
        sw      t4, 84(s11)
        lw      t1, 88(s11)
        lw      t2, 92(s11)
        lw      t3, 832(s11)
        lw      t4, 836(s11)
        sw      t1, 832(s11)
        sw      t2, 836(s11)
        sw      t3, 88(s11)
        sw      t4, 92(s11)
        lw      t1, 96(s11)
        lw      t2, 100(s11)
        lw      t3, 192(s11)
        lw      t4, 196(s11)
        sw      t1, 192(s11)
        sw      t2, 196(s11)
        sw      t3, 96(s11)
        sw      t4, 100(s11)
        lw      t1, 104(s11)
        lw      t2, 108(s11)
        lw      t3, 704(s11)
        lw      t4, 708(s11)
        sw      t1, 704(s11)
        sw      t2, 708(s11)
        sw      t3, 104(s11)
        sw      t4, 108(s11)
        lw      t1, 112(s11)
        lw      t2, 116(s11)
        lw      t3, 448(s11)
        lw      t4, 452(s11)
        sw      t1, 448(s11)
        sw      t2, 452(s11)
        sw      t3, 112(s11)
        sw      t4, 116(s11)
        lw      t1, 120(s11)
        lw      t2, 124(s11)
        lw      t3, 960(s11)
        lw      t4, 964(s11)
        sw      t1, 960(s11)
        sw      t2, 964(s11)
        sw      t3, 120(s11)
        sw      t4, 124(s11)
        lw      t1, 136(s11)
        lw      t2, 140(s11)
        lw      t3, 544(s11)
        lw      t4, 548(s11)
        sw      t1, 544(s11)
        sw      t2, 548(s11)
        sw      t3, 136(s11)
        sw      t4, 140(s11)
        lw      t1, 144(s11)
        lw      t2, 148(s11)
        lw      t3, 288(s11)
        lw      t4, 292(s11)
        sw      t1, 288(s11)
        sw      t2, 292(s11)
        sw      t3, 144(s11)
        sw      t4, 148(s11)
        lw      t1, 152(s11)
        lw      t2, 156(s11)
        lw      t3, 800(s11)
        lw      t4, 804(s11)
        sw      t1, 800(s11)
        sw      t2, 804(s11)
        sw      t3, 152(s11)
        sw      t4, 156(s11)
        lw      t1, 168(s11)
        lw      t2, 172(s11)
        lw      t3, 672(s11)
        lw      t4, 676(s11)
        sw      t1, 672(s11)
        sw      t2, 676(s11)
        sw      t3, 168(s11)
        sw      t4, 172(s11)
        lw      t1, 176(s11)
        lw      t2, 180(s11)
        lw      t3, 416(s11)
        lw      t4, 420(s11)
        sw      t1, 416(s11)
        sw      t2, 420(s11)
        sw      t3, 176(s11)
        sw      t4, 180(s11)
        lw      t1, 184(s11)
        lw      t2, 188(s11)
        lw      t3, 928(s11)
        lw      t4, 932(s11)
        sw      t1, 928(s11)
        sw      t2, 932(s11)
        sw      t3, 184(s11)
        sw      t4, 188(s11)
        lw      t1, 200(s11)
        lw      t2, 204(s11)
        lw      t3, 608(s11)
        lw      t4, 612(s11)
        sw      t1, 608(s11)
        sw      t2, 612(s11)
        sw      t3, 200(s11)
        sw      t4, 204(s11)
        lw      t1, 208(s11)
        lw      t2, 212(s11)
        lw      t3, 352(s11)
        lw      t4, 356(s11)
        sw      t1, 352(s11)
        sw      t2, 356(s11)
        sw      t3, 208(s11)
        sw      t4, 212(s11)
        lw      t1, 216(s11)
        lw      t2, 220(s11)
        lw      t3, 864(s11)
        lw      t4, 868(s11)
        sw      t1, 864(s11)
        sw      t2, 868(s11)
        sw      t3, 216(s11)
        sw      t4, 220(s11)
        lw      t1, 232(s11)
        lw      t2, 236(s11)
        lw      t3, 736(s11)
        lw      t4, 740(s11)
        sw      t1, 736(s11)
        sw      t2, 740(s11)
        sw      t3, 232(s11)
        sw      t4, 236(s11)
        lw      t1, 240(s11)
        lw      t2, 244(s11)
        lw      t3, 480(s11)
        lw      t4, 484(s11)
        sw      t1, 480(s11)
        sw      t2, 484(s11)
        sw      t3, 240(s11)
        sw      t4, 244(s11)
        lw      t1, 248(s11)
        lw      t2, 252(s11)
        lw      t3, 992(s11)
        lw      t4, 996(s11)
        sw      t1, 992(s11)
        sw      t2, 996(s11)
        sw      t3, 248(s11)
        sw      t4, 252(s11)
        lw      t1, 264(s11)
        lw      t2, 268(s11)
        lw      t3, 528(s11)
        lw      t4, 532(s11)
        sw      t1, 528(s11)
        sw      t2, 532(s11)
        sw      t3, 264(s11)
        sw      t4, 268(s11)
        lw      t1, 280(s11)
        lw      t2, 284(s11)
        lw      t3, 784(s11)
        lw      t4, 788(s11)
        sw      t1, 784(s11)
        sw      t2, 788(s11)
        sw      t3, 280(s11)
        sw      t4, 284(s11)
        lw      t1, 296(s11)
        lw      t2, 300(s11)
        lw      t3, 656(s11)
        lw      t4, 660(s11)
        sw      t1, 656(s11)
        sw      t2, 660(s11)
        sw      t3, 296(s11)
        sw      t4, 300(s11)
        lw      t1, 304(s11)
        lw      t2, 308(s11)
        lw      t3, 400(s11)
        lw      t4, 404(s11)
        sw      t1, 400(s11)
        sw      t2, 404(s11)
        sw      t3, 304(s11)
        sw      t4, 308(s11)
        lw      t1, 312(s11)
        lw      t2, 316(s11)
        lw      t3, 912(s11)
        lw      t4, 916(s11)
        sw      t1, 912(s11)
        sw      t2, 916(s11)
        sw      t3, 312(s11)
        sw      t4, 316(s11)
        lw      t1, 328(s11)
        lw      t2, 332(s11)
        lw      t3, 592(s11)
        lw      t4, 596(s11)
        sw      t1, 592(s11)
        sw      t2, 596(s11)
        sw      t3, 328(s11)
        sw      t4, 332(s11)
        lw      t1, 344(s11)
        lw      t2, 348(s11)
        lw      t3, 848(s11)
        lw      t4, 852(s11)
        sw      t1, 848(s11)
        sw      t2, 852(s11)
        sw      t3, 344(s11)
        sw      t4, 348(s11)
        lw      t1, 360(s11)
        lw      t2, 364(s11)
        lw      t3, 720(s11)
        lw      t4, 724(s11)
        sw      t1, 720(s11)
        sw      t2, 724(s11)
        sw      t3, 360(s11)
        sw      t4, 364(s11)
        lw      t1, 368(s11)
        lw      t2, 372(s11)
        lw      t3, 464(s11)
        lw      t4, 468(s11)
        sw      t1, 464(s11)
        sw      t2, 468(s11)
        sw      t3, 368(s11)
        sw      t4, 372(s11)
        lw      t1, 376(s11)
        lw      t2, 380(s11)
        lw      t3, 976(s11)
        lw      t4, 980(s11)
        sw      t1, 976(s11)
        sw      t2, 980(s11)
        sw      t3, 376(s11)
        sw      t4, 380(s11)
        lw      t1, 392(s11)
        lw      t2, 396(s11)
        lw      t3, 560(s11)
        lw      t4, 564(s11)
        sw      t1, 560(s11)
        sw      t2, 564(s11)
        sw      t3, 392(s11)
        sw      t4, 396(s11)
        lw      t1, 408(s11)
        lw      t2, 412(s11)
        lw      t3, 816(s11)
        lw      t4, 820(s11)
        sw      t1, 816(s11)
        sw      t2, 820(s11)
        sw      t3, 408(s11)
        sw      t4, 412(s11)
        lw      t1, 424(s11)
        lw      t2, 428(s11)
        lw      t3, 688(s11)
        lw      t4, 692(s11)
        sw      t1, 688(s11)
        sw      t2, 692(s11)
        sw      t3, 424(s11)
        sw      t4, 428(s11)
        lw      t1, 440(s11)
        lw      t2, 444(s11)
        lw      t3, 944(s11)
        lw      t4, 948(s11)
        sw      t1, 944(s11)
        sw      t2, 948(s11)
        sw      t3, 440(s11)
        sw      t4, 444(s11)
        lw      t1, 456(s11)
        lw      t2, 460(s11)
        lw      t3, 624(s11)
        lw      t4, 628(s11)
        sw      t1, 624(s11)
        sw      t2, 628(s11)
        sw      t3, 456(s11)
        sw      t4, 460(s11)
        lw      t1, 472(s11)
        lw      t2, 476(s11)
        lw      t3, 880(s11)
        lw      t4, 884(s11)
        sw      t1, 880(s11)
        sw      t2, 884(s11)
        sw      t3, 472(s11)
        sw      t4, 476(s11)
        lw      t1, 488(s11)
        lw      t2, 492(s11)
        lw      t3, 752(s11)
        lw      t4, 756(s11)
        sw      t1, 752(s11)
        sw      t2, 756(s11)
        sw      t3, 488(s11)
        sw      t4, 492(s11)
        lw      t1, 504(s11)
        lw      t2, 508(s11)
        lw      t3, 1008(s11)
        lw      t4, 1012(s11)
        sw      t1, 1008(s11)
        sw      t2, 1012(s11)
        sw      t3, 504(s11)
        sw      t4, 508(s11)
        lw      t1, 536(s11)
        lw      t2, 540(s11)
        lw      t3, 776(s11)
        lw      t4, 780(s11)
        sw      t1, 776(s11)
        sw      t2, 780(s11)
        sw      t3, 536(s11)
        sw      t4, 540(s11)
        lw      t1, 552(s11)
        lw      t2, 556(s11)
        lw      t3, 648(s11)
        lw      t4, 652(s11)
        sw      t1, 648(s11)
        sw      t2, 652(s11)
        sw      t3, 552(s11)
        sw      t4, 556(s11)
        lw      t1, 568(s11)
        lw      t2, 572(s11)
        lw      t3, 904(s11)
        lw      t4, 908(s11)
        sw      t1, 904(s11)
        sw      t2, 908(s11)
        sw      t3, 568(s11)
        sw      t4, 572(s11)
        lw      t1, 600(s11)
        lw      t2, 604(s11)
        lw      t3, 840(s11)
        lw      t4, 844(s11)
        sw      t1, 840(s11)
        sw      t2, 844(s11)
        sw      t3, 600(s11)
        sw      t4, 604(s11)
        lw      t1, 616(s11)
        lw      t2, 620(s11)
        lw      t3, 712(s11)
        lw      t4, 716(s11)
        sw      t1, 712(s11)
        sw      t2, 716(s11)
        sw      t3, 616(s11)
        sw      t4, 620(s11)
        lw      t1, 632(s11)
        lw      t2, 636(s11)
        lw      t3, 968(s11)
        lw      t4, 972(s11)
        sw      t1, 968(s11)
        sw      t2, 972(s11)
        sw      t3, 632(s11)
        sw      t4, 636(s11)
        lw      t1, 664(s11)
        lw      t2, 668(s11)
        lw      t3, 808(s11)
        lw      t4, 812(s11)
        sw      t1, 808(s11)
        sw      t2, 812(s11)
        sw      t3, 664(s11)
        sw      t4, 668(s11)
        lw      t1, 696(s11)
        lw      t2, 700(s11)
        lw      t3, 936(s11)
        lw      t4, 940(s11)
        sw      t1, 936(s11)
        sw      t2, 940(s11)
        sw      t3, 696(s11)
        sw      t4, 700(s11)
        lw      t1, 728(s11)
        lw      t2, 732(s11)
        lw      t3, 872(s11)
        lw      t4, 876(s11)
        sw      t1, 872(s11)
        sw      t2, 876(s11)
        sw      t3, 728(s11)
        sw      t4, 732(s11)
        lw      t1, 760(s11)
        lw      t2, 764(s11)
        lw      t3, 1000(s11)
        lw      t4, 1004(s11)
        sw      t1, 1000(s11)
        sw      t2, 1004(s11)
        sw      t3, 760(s11)
        sw      t4, 764(s11)
        lw      t1, 824(s11)
        lw      t2, 828(s11)
        lw      t3, 920(s11)
        lw      t4, 924(s11)
        sw      t1, 920(s11)
        sw      t2, 924(s11)
        sw      t3, 824(s11)
        sw      t4, 828(s11)
        lw      t1, 888(s11)
        lw      t2, 892(s11)
        lw      t3, 984(s11)
        lw      t4, 988(s11)
        sw      t1, 984(s11)
        sw      t2, 988(s11)
        sw      t3, 888(s11)
        sw      t4, 892(s11)


# Stage 0--2

        mv      t0, s11
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker
        addi    t0, t0, 64
        jal     stage_0_2_ker

# Stage 3--5

        mv      t0, s11
        li      s0, 0
        jal     stage_3_5_ker
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    t0, t0, 8  
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    s0, s0, 1
        addi    t0, t0, 8
        jal     stage_3_5_ker     
        addi    s0, s0, 1
        addi    t0, t0, 8
        jal     stage_3_5_ker     
        addi    s0, s0, 1
        addi    t0, t0, 8
        jal     stage_3_5_ker 

        addi    t0, s11, 512
        li      s0, 0
        jal     stage_3_5_ker     
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     
        addi    t0, t0, 8  
        addi    s0, s0, 1
        jal     stage_3_5_ker   
        addi    t0, t0, 8
        addi    s0, s0, 1
        jal     stage_3_5_ker     

# Stage 6

        lw      s1, 0(s11)
        lw      s2, 4(s11)
        lw      s3, 8(s11)
        lw      s4, 12(s11)
        lw      s5, 16(s11)
        lw      s6, 20(s11)
        lw      s8, 24(s11)
        lw      s9, 28(s11)
        lw      a2, 512(s11)
        lw      a3, 516(s11)
        lw      a4, 520(s11)
        lw      a5, 524(s11)
        lw      a6, 528(s11)
        lw      a7, 532(s11)
        lw      t2, 536(s11)
        lw      t3, 540(s11)
        li      t0, 8192
        li      t1, 0
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, 8182
        li      t1, -401
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, 8152
        li      t1, -802
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, 8103
        li      t1, -1202
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 512(s11)
        sw      a3, 516(s11)
        sw      a4, 520(s11)
        sw      a5, 524(s11)
        sw      a6, 528(s11)
        sw      a7, 532(s11)
        sw      t2, 536(s11)
        sw      t3, 540(s11)
        sw      s1, 0(s11)
        sw      s2, 4(s11)
        sw      s3, 8(s11)
        sw      s4, 12(s11)
        sw      s5, 16(s11)
        sw      s6, 20(s11)
        sw      s8, 24(s11)
        sw      s9, 28(s11)
        lw      s1, 32(s11)
        lw      s2, 36(s11)
        lw      s3, 40(s11)
        lw      s4, 44(s11)
        lw      s5, 48(s11)
        lw      s6, 52(s11)
        lw      s8, 56(s11)
        lw      s9, 60(s11)
        lw      a2, 544(s11)
        lw      a3, 548(s11)
        lw      a4, 552(s11)
        lw      a5, 556(s11)
        lw      a6, 560(s11)
        lw      a7, 564(s11)
        lw      t2, 568(s11)
        lw      t3, 572(s11)
        li      t0, 8034
        li      t1, -1598
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, 7946
        li      t1, -1990
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, 7839
        li      t1, -2378
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, 7713
        li      t1, -2759
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 544(s11)
        sw      a3, 548(s11)
        sw      a4, 552(s11)
        sw      a5, 556(s11)
        sw      a6, 560(s11)
        sw      a7, 564(s11)
        sw      t2, 568(s11)
        sw      t3, 572(s11)
        sw      s1, 32(s11)
        sw      s2, 36(s11)
        sw      s3, 40(s11)
        sw      s4, 44(s11)
        sw      s5, 48(s11)
        sw      s6, 52(s11)
        sw      s8, 56(s11)
        sw      s9, 60(s11)
        lw      s1, 64(s11)
        lw      s2, 68(s11)
        lw      s3, 72(s11)
        lw      s4, 76(s11)
        lw      s5, 80(s11)
        lw      s6, 84(s11)
        lw      s8, 88(s11)
        lw      s9, 92(s11)
        lw      a2, 576(s11)
        lw      a3, 580(s11)
        lw      a4, 584(s11)
        lw      a5, 588(s11)
        lw      a6, 592(s11)
        lw      a7, 596(s11)
        lw      t2, 600(s11)
        lw      t3, 604(s11)
        li      t0, 7568
        li      t1, -3134
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, 7405
        li      t1, -3502
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, 7224
        li      t1, -3861
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, 7026
        li      t1, -4211
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 576(s11)
        sw      a3, 580(s11)
        sw      a4, 584(s11)
        sw      a5, 588(s11)
        sw      a6, 592(s11)
        sw      a7, 596(s11)
        sw      t2, 600(s11)
        sw      t3, 604(s11)
        sw      s1, 64(s11)
        sw      s2, 68(s11)
        sw      s3, 72(s11)
        sw      s4, 76(s11)
        sw      s5, 80(s11)
        sw      s6, 84(s11)
        sw      s8, 88(s11)
        sw      s9, 92(s11)
        lw      s1, 96(s11)
        lw      s2, 100(s11)
        lw      s3, 104(s11)
        lw      s4, 108(s11)
        lw      s5, 112(s11)
        lw      s6, 116(s11)
        lw      s8, 120(s11)
        lw      s9, 124(s11)
        lw      a2, 608(s11)
        lw      a3, 612(s11)
        lw      a4, 616(s11)
        lw      a5, 620(s11)
        lw      a6, 624(s11)
        lw      a7, 628(s11)
        lw      t2, 632(s11)
        lw      t3, 636(s11)
        li      t0, 6811
        li      t1, -4551
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, 6579
        li      t1, -4879
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, 6332
        li      t1, -5196
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, 6069
        li      t1, -5501
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 608(s11)
        sw      a3, 612(s11)
        sw      a4, 616(s11)
        sw      a5, 620(s11)
        sw      a6, 624(s11)
        sw      a7, 628(s11)
        sw      t2, 632(s11)
        sw      t3, 636(s11)
        sw      s1, 96(s11)
        sw      s2, 100(s11)
        sw      s3, 104(s11)
        sw      s4, 108(s11)
        sw      s5, 112(s11)
        sw      s6, 116(s11)
        sw      s8, 120(s11)
        sw      s9, 124(s11)
        lw      s1, 128(s11)
        lw      s2, 132(s11)
        lw      s3, 136(s11)
        lw      s4, 140(s11)
        lw      s5, 144(s11)
        lw      s6, 148(s11)
        lw      s8, 152(s11)
        lw      s9, 156(s11)
        lw      a2, 640(s11)
        lw      a3, 644(s11)
        lw      a4, 648(s11)
        lw      a5, 652(s11)
        lw      a6, 656(s11)
        lw      a7, 660(s11)
        lw      t2, 664(s11)
        lw      t3, 668(s11)
        li      t0, 5792
        li      t1, -5792
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, 5501
        li      t1, -6069
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, 5196
        li      t1, -6332
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, 4879
        li      t1, -6579
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 640(s11)
        sw      a3, 644(s11)
        sw      a4, 648(s11)
        sw      a5, 652(s11)
        sw      a6, 656(s11)
        sw      a7, 660(s11)
        sw      t2, 664(s11)
        sw      t3, 668(s11)
        sw      s1, 128(s11)
        sw      s2, 132(s11)
        sw      s3, 136(s11)
        sw      s4, 140(s11)
        sw      s5, 144(s11)
        sw      s6, 148(s11)
        sw      s8, 152(s11)
        sw      s9, 156(s11)
        lw      s1, 160(s11)
        lw      s2, 164(s11)
        lw      s3, 168(s11)
        lw      s4, 172(s11)
        lw      s5, 176(s11)
        lw      s6, 180(s11)
        lw      s8, 184(s11)
        lw      s9, 188(s11)
        lw      a2, 672(s11)
        lw      a3, 676(s11)
        lw      a4, 680(s11)
        lw      a5, 684(s11)
        lw      a6, 688(s11)
        lw      a7, 692(s11)
        lw      t2, 696(s11)
        lw      t3, 700(s11)
        li      t0, 4551
        li      t1, -6811
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, 4211
        li      t1, -7026
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, 3861
        li      t1, -7224
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, 3502
        li      t1, -7405
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 672(s11)
        sw      a3, 676(s11)
        sw      a4, 680(s11)
        sw      a5, 684(s11)
        sw      a6, 688(s11)
        sw      a7, 692(s11)
        sw      t2, 696(s11)
        sw      t3, 700(s11)
        sw      s1, 160(s11)
        sw      s2, 164(s11)
        sw      s3, 168(s11)
        sw      s4, 172(s11)
        sw      s5, 176(s11)
        sw      s6, 180(s11)
        sw      s8, 184(s11)
        sw      s9, 188(s11)
        lw      s1, 192(s11)
        lw      s2, 196(s11)
        lw      s3, 200(s11)
        lw      s4, 204(s11)
        lw      s5, 208(s11)
        lw      s6, 212(s11)
        lw      s8, 216(s11)
        lw      s9, 220(s11)
        lw      a2, 704(s11)
        lw      a3, 708(s11)
        lw      a4, 712(s11)
        lw      a5, 716(s11)
        lw      a6, 720(s11)
        lw      a7, 724(s11)
        lw      t2, 728(s11)
        lw      t3, 732(s11)
        li      t0, 3134
        li      t1, -7568
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, 2759
        li      t1, -7713
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, 2378
        li      t1, -7839
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, 1990
        li      t1, -7946
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 704(s11)
        sw      a3, 708(s11)
        sw      a4, 712(s11)
        sw      a5, 716(s11)
        sw      a6, 720(s11)
        sw      a7, 724(s11)
        sw      t2, 728(s11)
        sw      t3, 732(s11)
        sw      s1, 192(s11)
        sw      s2, 196(s11)
        sw      s3, 200(s11)
        sw      s4, 204(s11)
        sw      s5, 208(s11)
        sw      s6, 212(s11)
        sw      s8, 216(s11)
        sw      s9, 220(s11)
        lw      s1, 224(s11)
        lw      s2, 228(s11)
        lw      s3, 232(s11)
        lw      s4, 236(s11)
        lw      s5, 240(s11)
        lw      s6, 244(s11)
        lw      s8, 248(s11)
        lw      s9, 252(s11)
        lw      a2, 736(s11)
        lw      a3, 740(s11)
        lw      a4, 744(s11)
        lw      a5, 748(s11)
        lw      a6, 752(s11)
        lw      a7, 756(s11)
        lw      t2, 760(s11)
        lw      t3, 764(s11)
        li      t0, 1598
        li      t1, -8034
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, 1202
        li      t1, -8103
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, 802
        li      t1, -8152
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, 401
        li      t1, -8182
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 736(s11)
        sw      a3, 740(s11)
        sw      a4, 744(s11)
        sw      a5, 748(s11)
        sw      a6, 752(s11)
        sw      a7, 756(s11)
        sw      t2, 760(s11)
        sw      t3, 764(s11)
        sw      s1, 224(s11)
        sw      s2, 228(s11)
        sw      s3, 232(s11)
        sw      s4, 236(s11)
        sw      s5, 240(s11)
        sw      s6, 244(s11)
        sw      s8, 248(s11)
        sw      s9, 252(s11)
        lw      s1, 256(s11)
        lw      s2, 260(s11)
        lw      s3, 264(s11)
        lw      s4, 268(s11)
        lw      s5, 272(s11)
        lw      s6, 276(s11)
        lw      s8, 280(s11)
        lw      s9, 284(s11)
        lw      a2, 768(s11)
        lw      a3, 772(s11)
        lw      a4, 776(s11)
        lw      a5, 780(s11)
        lw      a6, 784(s11)
        lw      a7, 788(s11)
        lw      t2, 792(s11)
        lw      t3, 796(s11)
        li      t0, 0
        li      t1, -8192
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, -401
        li      t1, -8182
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, -802
        li      t1, -8152
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, -1202
        li      t1, -8103
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 768(s11)
        sw      a3, 772(s11)
        sw      a4, 776(s11)
        sw      a5, 780(s11)
        sw      a6, 784(s11)
        sw      a7, 788(s11)
        sw      t2, 792(s11)
        sw      t3, 796(s11)
        sw      s1, 256(s11)
        sw      s2, 260(s11)
        sw      s3, 264(s11)
        sw      s4, 268(s11)
        sw      s5, 272(s11)
        sw      s6, 276(s11)
        sw      s8, 280(s11)
        sw      s9, 284(s11)
        lw      s1, 288(s11)
        lw      s2, 292(s11)
        lw      s3, 296(s11)
        lw      s4, 300(s11)
        lw      s5, 304(s11)
        lw      s6, 308(s11)
        lw      s8, 312(s11)
        lw      s9, 316(s11)
        lw      a2, 800(s11)
        lw      a3, 804(s11)
        lw      a4, 808(s11)
        lw      a5, 812(s11)
        lw      a6, 816(s11)
        lw      a7, 820(s11)
        lw      t2, 824(s11)
        lw      t3, 828(s11)
        li      t0, -1598
        li      t1, -8034
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, -1990
        li      t1, -7946
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, -2378
        li      t1, -7839
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, -2759
        li      t1, -7713
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 800(s11)
        sw      a3, 804(s11)
        sw      a4, 808(s11)
        sw      a5, 812(s11)
        sw      a6, 816(s11)
        sw      a7, 820(s11)
        sw      t2, 824(s11)
        sw      t3, 828(s11)
        sw      s1, 288(s11)
        sw      s2, 292(s11)
        sw      s3, 296(s11)
        sw      s4, 300(s11)
        sw      s5, 304(s11)
        sw      s6, 308(s11)
        sw      s8, 312(s11)
        sw      s9, 316(s11)
        lw      s1, 320(s11)
        lw      s2, 324(s11)
        lw      s3, 328(s11)
        lw      s4, 332(s11)
        lw      s5, 336(s11)
        lw      s6, 340(s11)
        lw      s8, 344(s11)
        lw      s9, 348(s11)
        lw      a2, 832(s11)
        lw      a3, 836(s11)
        lw      a4, 840(s11)
        lw      a5, 844(s11)
        lw      a6, 848(s11)
        lw      a7, 852(s11)
        lw      t2, 856(s11)
        lw      t3, 860(s11)
        li      t0, -3134
        li      t1, -7568
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, -3502
        li      t1, -7405
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, -3861
        li      t1, -7224
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, -4211
        li      t1, -7026
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 832(s11)
        sw      a3, 836(s11)
        sw      a4, 840(s11)
        sw      a5, 844(s11)
        sw      a6, 848(s11)
        sw      a7, 852(s11)
        sw      t2, 856(s11)
        sw      t3, 860(s11)
        sw      s1, 320(s11)
        sw      s2, 324(s11)
        sw      s3, 328(s11)
        sw      s4, 332(s11)
        sw      s5, 336(s11)
        sw      s6, 340(s11)
        sw      s8, 344(s11)
        sw      s9, 348(s11)
        lw      s1, 352(s11)
        lw      s2, 356(s11)
        lw      s3, 360(s11)
        lw      s4, 364(s11)
        lw      s5, 368(s11)
        lw      s6, 372(s11)
        lw      s8, 376(s11)
        lw      s9, 380(s11)
        lw      a2, 864(s11)
        lw      a3, 868(s11)
        lw      a4, 872(s11)
        lw      a5, 876(s11)
        lw      a6, 880(s11)
        lw      a7, 884(s11)
        lw      t2, 888(s11)
        lw      t3, 892(s11)
        li      t0, -4551
        li      t1, -6811
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, -4879
        li      t1, -6579
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, -5196
        li      t1, -6332
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, -5501
        li      t1, -6069
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 864(s11)
        sw      a3, 868(s11)
        sw      a4, 872(s11)
        sw      a5, 876(s11)
        sw      a6, 880(s11)
        sw      a7, 884(s11)
        sw      t2, 888(s11)
        sw      t3, 892(s11)
        sw      s1, 352(s11)
        sw      s2, 356(s11)
        sw      s3, 360(s11)
        sw      s4, 364(s11)
        sw      s5, 368(s11)
        sw      s6, 372(s11)
        sw      s8, 376(s11)
        sw      s9, 380(s11)
        lw      s1, 384(s11)
        lw      s2, 388(s11)
        lw      s3, 392(s11)
        lw      s4, 396(s11)
        lw      s5, 400(s11)
        lw      s6, 404(s11)
        lw      s8, 408(s11)
        lw      s9, 412(s11)
        lw      a2, 896(s11)
        lw      a3, 900(s11)
        lw      a4, 904(s11)
        lw      a5, 908(s11)
        lw      a6, 912(s11)
        lw      a7, 916(s11)
        lw      t2, 920(s11)
        lw      t3, 924(s11)
        li      t0, -5792
        li      t1, -5792
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, -6069
        li      t1, -5501
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, -6332
        li      t1, -5196
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, -6579
        li      t1, -4879
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 896(s11)
        sw      a3, 900(s11)
        sw      a4, 904(s11)
        sw      a5, 908(s11)
        sw      a6, 912(s11)
        sw      a7, 916(s11)
        sw      t2, 920(s11)
        sw      t3, 924(s11)
        sw      s1, 384(s11)
        sw      s2, 388(s11)
        sw      s3, 392(s11)
        sw      s4, 396(s11)
        sw      s5, 400(s11)
        sw      s6, 404(s11)
        sw      s8, 408(s11)
        sw      s9, 412(s11)
        lw      s1, 416(s11)
        lw      s2, 420(s11)
        lw      s3, 424(s11)
        lw      s4, 428(s11)
        lw      s5, 432(s11)
        lw      s6, 436(s11)
        lw      s8, 440(s11)
        lw      s9, 444(s11)
        lw      a2, 928(s11)
        lw      a3, 932(s11)
        lw      a4, 936(s11)
        lw      a5, 940(s11)
        lw      a6, 944(s11)
        lw      a7, 948(s11)
        lw      t2, 952(s11)
        lw      t3, 956(s11)
        li      t0, -6811
        li      t1, -4551
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, -7026
        li      t1, -4211
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, -7224
        li      t1, -3861
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, -7405
        li      t1, -3502
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 928(s11)
        sw      a3, 932(s11)
        sw      a4, 936(s11)
        sw      a5, 940(s11)
        sw      a6, 944(s11)
        sw      a7, 948(s11)
        sw      t2, 952(s11)
        sw      t3, 956(s11)
        sw      s1, 416(s11)
        sw      s2, 420(s11)
        sw      s3, 424(s11)
        sw      s4, 428(s11)
        sw      s5, 432(s11)
        sw      s6, 436(s11)
        sw      s8, 440(s11)
        sw      s9, 444(s11)
        lw      s1, 448(s11)
        lw      s2, 452(s11)
        lw      s3, 456(s11)
        lw      s4, 460(s11)
        lw      s5, 464(s11)
        lw      s6, 468(s11)
        lw      s8, 472(s11)
        lw      s9, 476(s11)
        lw      a2, 960(s11)
        lw      a3, 964(s11)
        lw      a4, 968(s11)
        lw      a5, 972(s11)
        lw      a6, 976(s11)
        lw      a7, 980(s11)
        lw      t2, 984(s11)
        lw      t3, 988(s11)
        li      t0, -7568
        li      t1, -3134
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, -7713
        li      t1, -2759
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, -7839
        li      t1, -2378
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, -7946
        li      t1, -1990
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 960(s11)
        sw      a3, 964(s11)
        sw      a4, 968(s11)
        sw      a5, 972(s11)
        sw      a6, 976(s11)
        sw      a7, 980(s11)
        sw      t2, 984(s11)
        sw      t3, 988(s11)
        sw      s1, 448(s11)
        sw      s2, 452(s11)
        sw      s3, 456(s11)
        sw      s4, 460(s11)
        sw      s5, 464(s11)
        sw      s6, 468(s11)
        sw      s8, 472(s11)
        sw      s9, 476(s11)
        lw      s1, 480(s11)
        lw      s2, 484(s11)
        lw      s3, 488(s11)
        lw      s4, 492(s11)
        lw      s5, 496(s11)
        lw      s6, 500(s11)
        lw      s8, 504(s11)
        lw      s9, 508(s11)
        lw      a2, 992(s11)
        lw      a3, 996(s11)
        lw      a4, 1000(s11)
        lw      a5, 1004(s11)
        lw      a6, 1008(s11)
        lw      a7, 1012(s11)
        lw      t2, 1016(s11)
        lw      t3, 1020(s11)
        li      t0, -8034
        li      t1, -1598
        mul     t4, a2, t0
        mul     t5, a3, t1
        sub     t4, t4, t5
        mul     t5, a2, t1
        mul     t6, a3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a2, s1, t4
        sub     a3, s2, t5
        add     s1, s1, t4
        add     s2, s2, t5
        li      t0, -8103
        li      t1, -1202
        mul     t4, a4, t0
        mul     t5, a5, t1
        sub     t4, t4, t5
        mul     t5, a4, t1
        mul     t6, a5, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a4, s3, t4
        sub     a5, s4, t5
        add     s3, s3, t4
        add     s4, s4, t5
        li      t0, -8152
        li      t1, -802
        mul     t4, a6, t0
        mul     t5, a7, t1
        sub     t4, t4, t5
        mul     t5, a6, t1
        mul     t6, a7, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     a6, s5, t4
        sub     a7, s6, t5
        add     s5, s5, t4
        add     s6, s6, t5
        li      t0, -8182
        li      t1, -401
        mul     t4, t2, t0
        mul     t5, t3, t1
        sub     t4, t4, t5
        mul     t5, t2, t1
        mul     t6, t3, t0
        add     t5, t5, t6
        srai    t4, t4, 13
        srai    t5, t5, 13
        sub     t2, s8, t4
        sub     t3, s9, t5
        add     s8, s8, t4
        add     s9, s9, t5
        sw      a2, 992(s11)
        sw      a3, 996(s11)
        sw      a4, 1000(s11)
        sw      a5, 1004(s11)
        sw      a6, 1008(s11)
        sw      a7, 1012(s11)
        sw      t2, 1016(s11)
        sw      t3, 1020(s11)
        sw      s1, 480(s11)
        sw      s2, 484(s11)
        sw      s3, 488(s11)
        sw      s4, 492(s11)
        sw      s5, 496(s11)
        sw      s6, 500(s11)
        sw      s8, 504(s11)
        sw      s9, 508(s11)


# The function returns
return: 
        lw      ra, 12(sp)
        addi    sp, sp, 16
        jr      ra

# Simple Implementation for N != 128
simple:
# Reverse Permutation
# s0 = N, t0 = i_3, s1 = j_3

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

# s0 = N, t0 = i, t1 = j, t2 = k, t3 = l, t4 = m
        la      s8, expTable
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

        j       return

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