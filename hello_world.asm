section .data
    result db "hello world", 10
    result_len equ $ - result

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, result
    mov rdx, result_len
    syscall

    mov rax, 60
    mov rdi, 0
    syscall

