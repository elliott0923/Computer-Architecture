.globl __start

.rodata
    msg0: .string "This is p2 (max subarray sum)"
    msg1: .string "\nThe result is: "
.data
    A:   .word -2, 1, -3, 4, -1, 2, 1, -5, 4, 7, -9, 1, -2, 4, -3, 10
    len: .word 16

.text

__start:
    # print msg
    li a0, 4
    la a1, msg0
    ecall
    
    lw t1, len        # t1 = len
    la t2, A          # t2 = base address of A

    ### TODO ###
    # t3 = i , t4 tmp_sum, t5 max_sum, t6 A[i], a2 = &A[i]
    lw t4, 0(t2)    # t4 = A[0]
    mv t5, t4       # max_sum = tmp_sum = A[0]
    li t3, 1        # i = 1

loop:
    beq t3, t1, end  # if i == len, break
    slli a2, t3, 2    
    add a2, a2, t2 # a2 = &A[i]
    lw t6, 0(a2)      # t6 = A[i]

    # tmp_sum = max(A[i], tmp_sum + A[i])
    add t4, t4, t6    # tmp_sum += A[i]
    blt t4, t6, update_tmp_sum # tmp_sum + A[i] <A[i]
    j check_max_sum

update_tmp_sum:
    mv t4, t6         # tmp_sum = A[i]

check_max_sum:
    blt t5, t4, update_max_sum
    j loop_continue

update_max_sum:
    mv t5, t4         # max_sum = tmp_sum

loop_continue:
    addi t3, t3, 1    # i++
    j loop
end:
    mv t0, t5
    j done
done:
    # print result
    li a0, 4
    la a1, msg1
    ecall
    li a0, 1
    mv a1, t0
    ecall

    # exit
    li a0, 10
    ecall
