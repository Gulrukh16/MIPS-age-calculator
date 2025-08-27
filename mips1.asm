.data
prompt_year: .asciiz "\nEnter your birth year: "
prompt_month: .asciiz "\nEnter your birth month (1-12): "
prompt_day: .asciiz "\nEnter your birth day (1-31): "
current_year: .word 2025
current_month: .word 1
current_day: .word 22
output_age: .asciiz "\nYour calculated age is: "
error_msg: .asciiz "\nInvalid date entered. Please try again."

.text
.globl main

main:
    la $a0, prompt_year
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t0, $v0

    la $a0, prompt_month
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t1, $v0

    la $a0, prompt_day
    li $v0, 4
    syscall

    li $v0, 5
    syscall
    move $t2, $v0

    la $t3, current_year
    lw $t3, 0($t3)
    la $t4, current_month
    lw $t4, 0($t4)
    la $t5, current_day
    lw $t5, 0($t5)
    sub $t6, $t3, $t0
    blt $t4, $t1, adjust_year
    beq $t4, $t1, check_day
    j display_age

check_day:
    blt $t5, $t2, adjust_year
    j display_age

adjust_year:
    sub $t6, $t6, 1

display_age:
    la $a0, output_age
    li $v0, 4
    syscall

    move $a0, $t6
    li $v0, 1
    syscall

    j exit_program

exit_program:
    li $v0, 10
    syscall
