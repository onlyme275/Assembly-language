section .data
    MainMenu db " ===== Calculator ===== ", 10
             db " Press 'A' For the Addition ", 10
             db " Press 'S' for the subtract ", 10
             db " Press 'M' for the Multiply ", 10
             db " Press 'D' for the division ", 10
             db " Press 'E' for the Exit ", 10
             db " Enter Your choice: "
    MainMenu_len equ $ - MainMenu

    invalid db "Invalid input!", 10
    invalid_len equ $ - invalid

    num_1 db "Enter a first number: ", 10
    num1_msg equ $ - num_1

    num_2 db "Enter a second number: ", 10
    num2_msg equ $ - num_2

    result_msg db "The result is: ", 10
    result_msg_len equ $ - result_msg

    newline db 10

section .bss
    choice resb 2
    num1 resb 20
    num2 resb 20
    result resb 20

section .text
    global _start


print_str:
    mov rax, 1
    mov rdi, 1
    syscall
    ret

atoi:
    xor rax, rax
    xor rcx, rcx

.loop:
    movzx rcx, byte [rsi]
    cmp rcx, 10
    je .done

    cmp rcx, 0
    je .done 

    cmp rcx, '0'
    jb .done

    cmp rcx, '9'
    jg .done

    sub rcx, '0'
    imul rax, rax, 10
    add rax, rcx
    inc rsi
    jmp .loop

.done:
    ret

itoa:
    mov rcx, 0
    mov rbx, 10
    cmp rax, 0
    jge .positive

    neg rax
    push rax
    mov byte [rdi], '-'
    inc rdi
    inc rcx
    pop rax

.positive:
    lea rsi, [rdi+19]
    mov byte [rsi], 0
    dec rsi
    xor r8, r8


.divide:
    xor rdx, rdx
    div rbx
    add dl, '0'
    mov [rsi], dl
    dec rsi
    inc r8
    test rax, rax
    jnz .divide

    inc rsi
    mov rcx, r8
    mov rdi, rdi
    push rdi
    push rsi

.copy:
    mov al, [rsi]
    mov [rdi], al
    inc rsi
    inc rdi
    loop .copy
    mov byte [rdi], 10
    inc rdi
    pop rsi
    pop rdi
    mov rdx, r8
    add rdx, 1
    ret

_start:
    mov rsi, MainMenu
    mov rdx, MainMenu_len
    call print_str

    mov rax, 0
    mov rdi, 0
    mov rsi, choice
    mov rdx, 2
    syscall

    mov rsi, num_1
    mov rdx, num1_msg
    call print_str

    mov rax, 0
    mov rdi, 0
    mov rsi, num1
    mov rdx, 20
    syscall

    mov rsi, num_2
    mov rdx, num2_msg
    call print_str

    mov rax, 0
    mov rdi, 0
    mov rsi, num2
    mov rdx, 20
    syscall

    mov rsi, num1
    call atoi
    mov r13, rax

    mov rsi, num2
    call atoi
    mov r14, rax

    movzx rax, byte [choice]

    cmp rax, 'A'
    je add_function

    cmp rax, 'a'
    je add_function

    cmp rax, 'S'
    je sub_function

    cmp rax, 's'
    je sub_function

    cmp rax, 'M'
    je mul_function

    cmp rax, 'm'
    je mul_function

    cmp rax, 'D'
    je div_function

    cmp rax, 'd'
    je div_function

    cmp rax, 'E'
    je exit_function

    cmp rax, 'e'
    je exit_function

    mov rsi, invalid
    mov rdx, invalid_len
    call print_str

    jmp exit_function


add_function:
    mov rax, r13
    add rax, r14
    jmp print_result

sub_function:
    mov rax, r13
    sub rax, r14
    jmp print_result   

mul_function:
    mov rax, r13
    imul rax, r14
    jmp print_result

div_function:
    test r14, r14
    jz div_zero
    mov rax, r13
    cqo
    idiv r14
    jmp print_result

div_zero:
    mov rsi, invalid
    mov rdx, invalid_len
    call print_str
    jmp exit_function

print_result:
    push rax
    mov rsi, result_msg
    mov rdx, result_msg_len
    call print_str

    pop rax

    mov rdi, result
    call itoa

    mov rsi, result
    call print_str

exit_function:
    mov rax, 60
    xor rdi, rdi
    syscall 

