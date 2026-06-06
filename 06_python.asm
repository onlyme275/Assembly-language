global add_numbers

section .text

add_numbers:
    mov rax, rdi    ; first argument
    add rax, rsi    ; second argument
    ret