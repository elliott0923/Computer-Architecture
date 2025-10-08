.globl __start

.rodata
    msg0:   .string "This is p3(two sum, bonus)"
    msg1:   .string "\nThe result is: "
    msg2:   .string " and "

.data
    A:      .word 0, 4, 6,2,8,12,56, 9, 98,11,55
    len:    .word 11
    target: .word 2000
    hash:   .space 400  # 100 entries * 4 bytes

.text
__start:
    # print msg
    li a0, 4
    la a1, msg0
    ecall

    # load 
    la a2, A     
    lw a3, len        
    lw a4, target 
    la a5, hash 
    
    # Hint: you can directly use the element value as the hash index
    # i.e. hash[A[i]] = i
    # first, initialize hash table with -1

    ### TODO ###
    la t0, hash        # t0 = &hash[0]
    li t1, 100         # t1 = 長度 (100)
    li t2, -1          # t2 = -1，要寫進去的值

init_loop:
    beq t1, zero, init_done   # 如果 t1 == 0，跳出
    sw t2, 0(t0)              # *t0 = -1
    addi t0, t0, 4            # t0 += 4 (下一個 word)
    addi t1, t1, -1           # t1--
    j init_loop
init_done:
    
# a6 = i
# t3 = offset
    li a6, 0      # i = 0


main_loop:
    beq a3, zero, not_found
    beq a6, a3, not_found  # if i == len, break
    # read A[i]
    # using t3 to track the offset
    slli t3, a6, 2        # t3 = i * 4
    add t3, t3, a2      # t3 = &A[i]
    lw t4, 0(t3)          # t4 = A[i]

    # check if (target - A[i]) is in the hash table
    sub t5, a4, t4        # t5 = target - A[i]

    blt t5, zero, next
    li s3, 100
    bge t5, s3, next
    
    slli t6, t5, 2
    add t6, t6, a5
    lw a7, 0(t6)
    li s2, -1
    bne a7, s2, found      # if hash[target - A[i]] != -1, found

    
    slli t6, t4, 2
    add t6, t6, a5
    sw a6, 0(t6)           # hash[A[i]] = i
    addi a6, a6, 1
    j main_loop

next:
    addi a6, a6, 1
    j main_loop
    
found:
    mv t0, a7
    mv t1, a6
    j done


not_found:
    li t0, -1
    li t1, -1
done:
    # print result
    li a0, 4
    la a1, msg1
    ecall

    li a0, 1
    mv a1, t0
    ecall

    li a0, 4
    la a1, msg2
    ecall

    li a0, 1
    mv a1, t1
    ecall
    
    # exit
    li a0, 10
    ecall