.globl __start

.rodata
    msg0: .string "This is p1-1 (recursive)"
    msg1: .string "\nThe integer n: "
    msg2: .string "\nThe result is: "
.data
    n: .word 8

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
    
    jal ra, fib # do calculation in fib
    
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
       
fib:
    beq t1, zero, fib_base0
    addi t4, zero, 1
    beq t1, t4, fib_base1

    addi sp, sp, -16
    sw   ra, 12(sp)
    sw   t1,  8(sp)

    addi t1, t1, -1
    jal  ra, fib # fib(n-1)
    sw   t0,  4(sp) # save fib(n-1) in stack

    lw   t1,  8(sp)
    addi t1, t1, -2 # fib(n-2)
    jal  ra, fib

    lw   t5,  4(sp)
    add  t0,  t5, t0
    lw  ra, 12(sp)
    lw  t1,  8(sp)
    addi sp, sp, 16
    jalr zero, 0(ra)

fib_base0:
    addi t0, zero, 0
    jalr zero, 0(ra)

fib_base1:
    addi t0, zero, 1
    jalr zero, 0(ra)
