section .data
    heap_start dq 0
    heap_end   dq 0

    BLOCK_SIZE equ 32
    HEADER_SIZE equ 8
    
    FREE equ 1
    USED equ 0

section .bss
    heap resb 1024

section .text
    global _start

_start:
    mov rax, heap
    mov [heap_start], rax
    add rax, 1024
    mov [heap_end], rax

    mov rbx, [heap_start]

allocate:
    mov rcx, [heap_end]

search_loop:
    cmp rbx, rcx
    jge no_memory

    mov al, [rbx]

    cmp al, FREE
    jne next_block

    mov rdx, [rbx+1]
    cmp rdx, BLOCK_SIZE
    jl next_block

    mov byte [rbx], USED

    lea rax, [rbx+HEADER_SIZE]
    jmp use_block

next_block:
    add rbx, BLOCK_SIZE
    jmp search_loop

no_memory:
    mov rax, 0
    jmp exit

use_block:
    mov byte [rax], 'A'
    mov byte [rax+1], 'B'
    mov byte [rax+2], 'C'

    sub rax, HEADER_SIZE
    mov byte [rax], FREE

exit:
    mov rax, 60
    mov rdi, rdi
    syscall

    