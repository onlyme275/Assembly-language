section .data
    some db "Hello world"
    some_len equ $ - some

section .bss
    result resb 1

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, some
    mov rdx, some_len
    syscall

    mov rax, 60
    mov rdi, 0
    syscall
    

