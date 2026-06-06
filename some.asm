section .data
    main db "--------calcluator---------", 10
         db "press 'A' for add", 10
         db "press 'S' for subtration", 10
         db "press 'D' for Division", 10
         db "press 'E' for Exit", 10
         db "Enter your choice: "
    main_len equ $ - main

    first db "Enter a first number: "
    first_len equ $ - first

    second db "Enter a second number: "
    second_len equ $ - second

    result_msg db "The result is: "
    result_msg_len equ $ - result_msg 

    invalid db "Invalid input!", 10
    invalid_len equ $ - invalid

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
    mov r9, rdi         

    cmp rax, 0
    jge .positive

    neg rax
    mov byte [rdi], '-'
    inc rdi
    inc rcx
        
.positive:
    lea rsi, [r9+19]    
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

.copy:
    mov al, [rsi]
    mov [rdi], al
    inc rsi
    inc rdi
    dec r8
    jnz .copy

    mov rsi, r9         
    mov rdx, rdi
    sub rdx, r9         
    ret
    

_start:
    mov rsi, main
    mov rdx, main_len
    call print_str

    mov rax, 0
    mov rdi, 0
    mov rsi, choice
    mov rdx, 2
    syscall

    mov rsi, first
    mov rdx, first_len
    call print_str

    mov rax, 0
    mov rdi, 0
    mov rsi, num1
    mov rdx, 20
    syscall

    mov rsi, second
    mov rdx, second_len
    call print_str

    mov rax, 0
    mov rdi, 0
    mov rsi, num2
    mov rdx, 20
    syscall

    mov rsi, num1
    call atoi
    mov r14, rax

    mov rsi, num2
    call atoi
    mov r15, rax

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

    cmp rax, 'D'
    je div_function

    cmp rax, 'd'
    je div_function

    cmp rax, 'E'
    je exit

    cmp rax, 'e'
    je exit

    mov rsi, invalid 
    mov rdx, invalid_len
    call print_str

    jmp exit

add_function:
    mov rax, r14
    add rax, r15
    jmp print_result

sub_function:
    mov rax, r14
    sub rax, r15
    jmp print_result

mul_function:
    mov rax, r14
    imul rax, r15
    jmp print_result

div_function:
    test r15, r15
    jz div_zero

    mov rax, r14
    cqo
    idiv r15
    jmp print_result

div_zero:
    mov rsi, invalid
    mov rdx, invalid_len
    call print_str
    jmp exit

print_result:
    push rax
    mov rsi, result_msg
    mov rdx, result_msg_len
    call print_str

    pop rax

    mov rdi, result
    call itoa

    call print_str

exit:
    mov rax, 60
    xor rdi, rdi
    syscall



