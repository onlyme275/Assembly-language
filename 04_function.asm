section .data
    infile  db "record.dat", 0
    outfile db "record.datout", 0

    name    db "xitiz", 10
    age     db 25

    msg_err db "Error msg!", 10
    msg_err_len equ $ - msg_err

section .bss
    buffer resb 32

section .text
    global _start

_start:
    mov rax, 2
    mov rdi, infile
    mov rsi, 0
    syscall

    cmp rax, 0
    jl use_default

    mov r12, rax
    jmp read_data

use_default:
    mov r12, -1

read_data:
    cmp r12, -1
    je skip_read

    mov rax, 0
    mov rdi, r12
    mov rsi, buffer
    mov rdx, 32
    syscall

skip_read:
    inc byte [age]

    mov al, [age]
    mov bl, 10
    div bl

    add al, '0'
    mov [buffer], al

    mov al, ah
    add al, '0'
    mov [buffer+1], al

    mov byte [buffer+2], 10

    mov rax, 2
    mov rdi, outfile
    mov rsi, 577
    mov rdx, 0666o
    syscall

    cmp rax, 0
    jl error_exit

    mov r13, rax

    mov rax, 1
    mov rdi, r13
    mov rsi, name
    mov rdx, 6
    syscall

    mov rax, 1
    mov rdi, r13
    mov rsi, buffer
    mov rdx, 3
    syscall

    mov rax, 3
    mov rdi, r13
    syscall

    mov rax, 60
    xor rdi, rdi
    syscall

error_exit:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg_err
    mov rdx, msg_err_len
    syscall

    mov rax, 60
    mov rdi, 1
    syscall

