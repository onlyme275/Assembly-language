; ============================================================
; x86-64 NASM COMPLETE LEARNING PROGRAM
; Linux 64-bit
;
; Concepts Covered:
; 1. Registers
; 2. Stack
; 3. Functions
; 4. Loops
; 5. Arrays
; 6. Conditions
; 7. Recursion
; 8. Bitwise Ops
; 9. Memory Addressing
; 10. Syscalls
; 11. Stack Frames
; 12. Flags
; 13. Pointer Logic
; 14. Reverse Engineering Style Patterns
; ============================================================

section .data

msg db "Assembly Learning Program",10
len_msg equ $-msg

newline db 10

numbers dq 10,20,30,40,50
numbers_len equ 5

buffer dq 0

section .bss

result resq 1

section .text
global _start

; ============================================================
; print_message
; write(1,msg,len)
; ============================================================

print_message:

    push rbp
    mov rbp, rsp

    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, len_msg
    syscall

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; add_numbers(a,b)
; rdi = a
; rsi = b
; return -> rax
; ============================================================

add_numbers:

    push rbp
    mov rbp, rsp

    mov rax, rdi
    add rax, rsi

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; subtract_numbers(a,b)
; ============================================================

subtract_numbers:

    push rbp
    mov rbp, rsp

    mov rax, rdi
    sub rax, rsi

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; multiply_numbers(a,b)
; ============================================================

multiply_numbers:

    push rbp
    mov rbp, rsp

    mov rax, rdi
    imul rax, rsi

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; divide_numbers(a,b)
; ============================================================

divide_numbers:

    push rbp
    mov rbp, rsp

    mov rax, rdi
    cqo
    idiv rsi

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; if_else_demo(x)
; ============================================================

if_else_demo:

    push rbp
    mov rbp, rsp

    cmp rdi, 0
    je equal_zero

    cmp rdi, 0
    jg greater_zero

less_zero:

    mov rax, -1
    jmp end_if

equal_zero:

    mov rax, 0
    jmp end_if

greater_zero:

    mov rax, 1

end_if:

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; loop_demo()
; ============================================================

loop_demo:

    push rbp
    mov rbp, rsp

    mov rcx, 10

loop_start:

    cmp rcx, 0
    je loop_end

    dec rcx
    jmp loop_start

loop_end:

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; array_sum(array,length)
; ============================================================

array_sum:

    push rbp
    mov rbp, rsp

    xor rax, rax
    xor rcx, rcx

sum_loop:

    cmp rcx, rsi
    jge sum_done

    add rax, [rdi + rcx*8]

    inc rcx
    jmp sum_loop

sum_done:

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; factorial(n)
; ============================================================

factorial:

    push rbp
    mov rbp, rsp

    cmp rdi, 1
    jg recurse

    mov rax, 1
    jmp factorial_end

recurse:

    push rdi

    dec rdi
    call factorial

    pop rbx

    imul rax, rbx

factorial_end:

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; fibonacci(n)
; ============================================================

fibonacci:

    push rbp
    mov rbp, rsp

    cmp rdi, 1
    jg fib_recurse

    mov rax, rdi
    jmp fib_end

fib_recurse:

    push rdi

    dec rdi
    call fibonacci

    mov rbx, rax

    pop rdi

    sub rdi, 2
    call fibonacci

    add rax, rbx

fib_end:

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; bitwise_demo(a,b)
; ============================================================

bitwise_demo:

    push rbp
    mov rbp, rsp

    mov rax, rdi

    and rax, rsi

    or rax, 1

    xor rax, 2

    shl rax, 1

    shr rax, 1

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; switch_demo(x)
; ============================================================

switch_demo:

    push rbp
    mov rbp, rsp

    cmp rdi, 1
    je case1

    cmp rdi, 2
    je case2

    cmp rdi, 3
    je case3

    jmp default_case

case1:

    mov rax, 100
    jmp switch_end

case2:

    mov rax, 200
    jmp switch_end

case3:

    mov rax, 300
    jmp switch_end

default_case:

    mov rax, -1

switch_end:

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; pointer_demo
; ============================================================

pointer_demo:

    push rbp
    mov rbp, rsp

    mov rax, [rdi]

    add rax, 5

    mov [rdi], rax

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; memory_copy(src,dst,length)
; ============================================================

memory_copy:

    push rbp
    mov rbp, rsp

    xor rcx, rcx

copy_loop:

    cmp rcx, rdx
    jge copy_done

    mov al, [rdi + rcx]
    mov [rsi + rcx], al

    inc rcx
    jmp copy_loop

copy_done:

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; compare_demo(a,b)
; ============================================================

compare_demo:

    push rbp
    mov rbp, rsp

    cmp rdi, rsi

    je equal_case
    jg greater_case
    jl lower_case

equal_case:

    mov rax, 0
    jmp compare_end

greater_case:

    mov rax, 1
    jmp compare_end

lower_case:

    mov rax, -1

compare_end:

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; stack_demo
; ============================================================

stack_demo:

    push rbp
    mov rbp, rsp

    push 10
    push 20
    push 30

    pop rax
    pop rbx
    pop rcx

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; flag_demo
; ============================================================

flag_demo:

    push rbp
    mov rbp, rsp

    mov rax, 5
    sub rax, 5

    ; ZF = 1 here

    mov rbx, -1
    add rbx, 1

    ; ZF = 1 again

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; nested_function_demo
; ============================================================

nested_function_demo:

    push rbp
    mov rbp, rsp

    mov rdi, 5
    mov rsi, 7
    call add_numbers

    mov rdi, rax
    mov rsi, 3
    call multiply_numbers

    mov rsp, rbp
    pop rbp
    ret

; ============================================================
; MAIN PROGRAM
; ============================================================

_start:

    ; ------------------------------------
    ; print message
    ; ------------------------------------

    call print_message

    ; ------------------------------------
    ; add_numbers(5,7)
    ; ------------------------------------

    mov rdi, 5
    mov rsi, 7
    call add_numbers

    mov [result], rax

    ; ------------------------------------
    ; subtract_numbers(20,5)
    ; ------------------------------------

    mov rdi, 20
    mov rsi, 5
    call subtract_numbers

    ; ------------------------------------
    ; multiply_numbers(6,7)
    ; ------------------------------------

    mov rdi, 6
    mov rsi, 7
    call multiply_numbers

    ; ------------------------------------
    ; divide_numbers(100,5)
    ; ------------------------------------

    mov rdi, 100
    mov rsi, 5
    call divide_numbers

    ; ------------------------------------
    ; if_else_demo(-5)
    ; ------------------------------------

    mov rdi, -5
    call if_else_demo

    ; ------------------------------------
    ; loop demo
    ; ------------------------------------

    call loop_demo

    ; ------------------------------------
    ; array_sum(numbers,5)
    ; ------------------------------------

    mov rdi, numbers
    mov rsi, numbers_len
    call array_sum

    ; ------------------------------------
    ; factorial(5)
    ; ------------------------------------

    mov rdi, 5
    call factorial

    ; ------------------------------------
    ; fibonacci(7)
    ; ------------------------------------

    mov rdi, 7
    call fibonacci

    ; ------------------------------------
    ; bitwise demo
    ; ------------------------------------

    mov rdi, 10
    mov rsi, 5
    call bitwise_demo

    ; ------------------------------------
    ; switch demo
    ; ------------------------------------

    mov rdi, 2
    call switch_demo

    ; ------------------------------------
    ; pointer demo
    ; ------------------------------------

    mov qword [buffer], 50

    mov rdi, buffer
    call pointer_demo

    ; ------------------------------------
    ; compare demo
    ; ------------------------------------

    mov rdi, 20
    mov rsi, 30
    call compare_demo

    ; ------------------------------------
    ; stack demo
    ; ------------------------------------

    call stack_demo

    ; ------------------------------------
    ; flags demo
    ; ------------------------------------

    call flag_demo

    ; ------------------------------------
    ; nested function demo
    ; ------------------------------------

    call nested_function_demo

    ; ========================================================
    ; EXIT
    ; ========================================================

    mov rax, 60
    xor rdi, rdi
    syscall