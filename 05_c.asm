section .data
    msg db "Hello %s, age = %d", 10, 0
    name db "xitiz", 0

section .text
    global main
    extern printf
    extern exit

main:

    ; -------------------------
    ; printf arguments (reverse order)
    ; -------------------------
    mov rdi, msg        ; format string
    mov rsi, name       ; %s
    mov rdx, 21         ; %d (age)

    xor rax, rax        ; required for variadic functions
    call printf

    ; -------------------------
    ; exit(0)
    ; -------------------------
    mov rdi, 0
    call exit