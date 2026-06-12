section .data progbits alloc write align=8
    msg db "hello", 0

section .bss
    result resd 1

section .text
    global _start

_start:
    mov bl, 0x45
    movzx eax, bl

    mov bl, 0x89
    movzx eax, bl

    mov bx, 0xABCD
    movzx ecx, bx

    mov bl, 0x05
    movsx eax, bl

    mov bl, 0x80
    movsx eax, bl

    mov bl, 0xFF
    movsx eax, bl

    mov bx, 0x8000
    movsx eax, bx

    mov eax, 0xDEADBEEF
    mov ebx, 0x12345678
    xchg eax, ebx

    mov ax, 0xAAAA
    mov bx, 0x5555
    xchg ax, bx

    mov al, 0xF0
    mov bl, 0x0F
    xchg al, bl

    xchg eax, eax

    mov bl, 0x80

    movzx eax, bl

    movsx ecx, bl

