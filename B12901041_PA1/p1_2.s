.globl __start

.rodata
    msg0: .string "This is p1-2 (iterative)"
    msg1: .string "\nThe integer n: "
    msg2: .string "\nThe result is: "
.data
    n: .word 10

.text

__start:
    # load n in t1
    lw t1, n
    # print msg
    li a0, 4
    la a1, msg0
    ecall
    li a0, 4
    la a1, msg1
    ecall
    li a0, 1
    mv a1, t1
    ecall
    
### TODO ###
    mv a0, t1
    jal ra, fib
    j done
fib:

    beq a0, zero, base0
    addi t1, zero, 1
    beq a0, t1, base1  

    addi t5, zero, 2      
    addi t2, zero, 0     
    addi t3, zero, 1      
    addi t6, a0, 1        

Loop:
    bge t5, t6, Exit      
    add t4, t2, t3       
    mv t2, t3             
    mv t3, t4
    mv t0, t4             
    addi t5, t5, 1
    j Loop

base0:
    addi t0, zero, 0
    j Exit

base1:
    addi t0, zero, 1

Exit:
    jalr zero, 0(ra)


    
done:
    # print msg
    li a0, 4
    la a1, msg2
    ecall
    # print result in t0
    li a0, 1
    mv a1, t0
    ecall
    
    #exit
    li a0, 10
    ecall


