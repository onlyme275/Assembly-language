section .data
    filename db "record.dat", 0
    name     db "xitiz", 10
    age      db 25

section .bss
    buffer resb 2          ; 1 byte for digit, 1 for newline

section .text
    global _start

_start:
    ; Open/create file
    mov rax, 2
    mov rdi, filename
    mov rsi, 577           ; O_WRONLY|O_CREAT|O_TRUNC
    mov rdx, 0666o         ; Use 'o' suffix for octal in NASM
    syscall
    mov r12, rax

    ; Write name
    mov rax, 1
    mov rdi, r12
    mov rsi, name
    mov rdx, 6             ; "xitiz" + newline = 6 bytes
    syscall

    ; Compute age digit and store in buffer
    inc byte [age]
    mov al, [age]
    add al, '0'
    mov [buffer], al
    mov byte [buffer + 1], 10  ; newline

    ; Write age
    mov rax, 1
    mov rdi, r12
    mov rsi, buffer
    mov rdx, 2
    syscall

    ; Close file
    mov rax, 3
    mov rdi, r12
    syscall

    ; Exit
    mov rax, 60
    xor rdi, rdi
    syscall

