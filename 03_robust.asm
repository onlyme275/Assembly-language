section .data
    filename db "record.dat", 0
    errmsg db "Error message", 10
    errmsg_len equ $ - errmsg

section .bss
    buffer resb 16

section .text
    global _start

_start:
    mov rax, 2
    mov rdi, filename
    mov rsi, 0
    syscall

    cmp rax, 0
    jl use_stdin

    mov r12, rax
    jmp read_data

use_stdin:
    mov r12, 0

read_data:
    mov rax, 0
    mov rdi, r12
    mov rsi, buffer
    mov rdx, 16
    syscall

    cmp rax, 0
    jl error_exit

    mov rax, 1
    mov rdi, 1
    mov rsi, buffer
    mov rdx, 16
    syscall

    cmp rax, 0
    jl error_exit

    mov rax, 60
    xor rdi, rdi
    syscall

error_exit:
    mov rax, 1
    mov rdi, 1
    mov rsi, errmsg
    mov rdx, errmsg_len
    syscall

    mov rax, 60
    mov rdi, 1
    syscall

