section .data
    target       db  169
    prompt       db  "Please enter a valid number: "
    prompt_len   equ $ - prompt
    lessmsg      db  "Value is more.", 10
    lessmsg_len  equ $ - lessmsg
    more         db  "Value is less.", 10
    more_len     equ $ - more
    equal        db  "You made the correct guess!", 10
    equal_len    equ $ - equal
    overflow     db  "Number out of range.", 10
    overflow_len equ $ - overflow
    retry        db  "Play again ( y/n ): "
    retry_len    equ $ - retry

section .bss
    input_buf resb 8
    digits    resb 5

section .text
    DEFAULT REL
    global _start

print:
    mov rax, 1
    mov rdi, 1
    syscall
    ret

read_char:
    mov rax, 0
    mov rdi, 0
    mov rsi, input_buf
    mov rdx, 1
    syscall                  ; destroys rcx and r11 — never use these as
    mov al, byte [input_buf] ; persistent counters across a call
    ret

_start:
game_start:
    mov rsi, prompt
    mov rdx, prompt_len
    call print

    xor r10, r10             ; r10 = digit count (safe: syscall won't touch it)

read_loop:
    cmp r10, 5
    jge end_read_loop

    call read_char           ; al = character read

    cmp al, 10               ; newline
    je  end_read_loop
    cmp al, 13               ; carriage return
    je  end_read_loop

    cmp al, '0'
    jl  do_overflow
    cmp al, '9'
    jg  do_overflow

    sub al, '0'              ; ASCII -> digit value

    lea r9, [digits]
    mov [r9 + r10], al       ; store digit

    inc r10
    jmp read_loop

end_read_loop:
    cmp r10, 0
    je  do_overflow          ; no input
    cmp r10, 3
    jg  do_overflow          ; more than 3 digits

    ; --- convert digit array -> integer in rbx ---
    xor rbx, rbx             ; accumulator
    xor r8,  r8              ; loop index

convert_loop:
    cmp r8, r10
    jge end_convert

    imul rbx, rbx, 10

    lea  r9, [digits]
    movzx rax, byte [r9 + r8]
    add  rbx, rax

    inc  r8
    jmp  convert_loop

end_convert:
    cmp rbx, 255
    jg  do_overflow

    movzx rax, byte [target]
    cmp rbx, rax
    je  do_equal
    jl  lower
    jg  greater

do_equal:
    mov rsi, equal
    mov rdx, equal_len
    call print
    jmp ask_retry

lower:                       ; guess < target → "value is more"
    mov rsi, more
    mov rdx, more_len
    call print
    jmp game_start

greater:                     ; guess > target → "value is less"
    mov rsi, lessmsg
    mov rdx, lessmsg_len
    call print
    jmp game_start

do_overflow:
    mov rsi, overflow
    mov rdx, overflow_len
    call print
    jmp game_start

ask_retry:
    mov rsi, retry
    mov rdx, retry_len
    call print

    call read_char

    cmp al, 'y'
    je  game_start
    cmp al, 'Y'
    je  game_start
    cmp al, 'n'
    je  exit_game
    cmp al, 'N'
    je  exit_game
    jmp ask_retry

exit_game:
    mov rax, 60
    xor rdi, rdi
    syscall
    