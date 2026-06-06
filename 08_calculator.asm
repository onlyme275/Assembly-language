section .data
    msg db "1-Add", 10 ,"2-Sub", 10 ,"3-mul", 10 ,"4-div", 10
    msg_len equ $ - msg

    msg4 db "Enter a choice: "
    msg_len4 equ $ - msg_len2

    msg1 db "Invalid choice!"
    msg_len1 equ $ - msg1

    msg2 db "Enter a first number: "
    msg_len2 equ $ - msg2

    msg3 db "Enter a second number: "
    msg_len3 equ $ - msg3

section .bss
    choice resb 2
    num1 resq 20
    num2 resq 20
    result resq 20

section .text
    global _start

_start:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, msg_len
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, choice
    mov rdx, 2
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, msg2
    mov rdx, msg_len2
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, num1
    mov rdx, 20
    syscall

    mov rax, 1
    mov rdi, 1
    mov rsi, msg3
    mov rdx, msg_len3
    syscall

    mov rax, 0
    mov rdi, 0
    mov rsi, num2
    mov rdx, 20
    syscall

    movzx rax, byte [num1]
    sub rax, '0'

    movzx rbx, byte [num2]
    sub rbx, '0'

    movzx r12, byte [choice]

    cmp r12, '1'
    je add_number

    cmp r12, '2'
    je sub_number

    cmp r12, '3'
    je  mul_number

    cmp r12, '4'
    je div_number

    jmp error

add_number:
    add rax, rbx
    jmp print_result

sub_number:
    sub rax, rbx
    jmp print_result

mul_number:
    imul rax, rbx
    jmp print_result

div_number:
    xor rdx, rdx
    div rbx
    jmp print_result


error:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg1
    mov rdx, msg_len1
    syscall

    mov rax, 60
    mov rdi, 1
    syscall

print_result:
    add rax, '0'
    mov byte [result], al
    mov byte [result+1], 10

    mov rax, 1
    mov rdi, 1
    mov rsi, result
    mov rdx, 2
    syscall 

    mov rax, 60
    mov rdi, 0
    syscall




