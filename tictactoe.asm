%define sys_read  0
%define sys_write 1
%define sys_exit  60
%define stdin     0
%define stdout    1

section .data
    new_line  db 13, 10
    game_draw db "_|_|_", 13, 10
              db "_|_|_", 13, 10
              db "_|_|_", 13, 10
    game_draw_len equ $ - game_draw

    game_pointer times 9 dq 0
    win_flag   db 0
    player     db 'x', 0

    msg_start  db "Ali Hassan Soomoro", 13, 10
    msg_start_len equ $ - msg_start

    msg_player  db "Player "
    msg_player_len equ $ - msg_player

    msg_win    db "WIN!", 13, 10
    msg_win_len equ $ - msg_win

    msg_type db "Type a position (1-9): "
    msg_type_len equ $ - msg_type

    msg_over db "Game Over! Player "
    msg_over_len equ $ - msg_over

section .bss
    input_buff resb 4

section .text
    global _start

_start:
    call set_game_pointer

main_loop:
    call clear_screen

    mov rsi, msg_start
    mov rdx, msg_start_len
    call print

    mov rsi, new_line
    mov rdx, 2
    call print

    mov rsi, msg_player
    mov rdx, msg_player_len
    call print

    lea rsi, [player]
    mov rdx, 1
    call print

    mov rsi, game_draw
    mov rdx, game_draw_len
    call print

    mov rsi, new_line
    mov rdx, 2
    call print

    mov rsi, msg_type
    mov rdx, msg_type_len
    call print

    call read_keyboard

    sub al, 49
    movzx rbx, al

    call update_draw

    call check

    cmp byte [win_flag], 1
    je game_over

    call change_player

    jmp main_loop

change_player:
    cmp byte [player], 'x'
    je .set_o
    mov byte [player], 'x'
    ret
    
.set_o:
    mov byte [player], 'o'
    ret

update_draw:
    lea rax, [game_pointer]
    mov rax, [rax + rbx*8]

    cmp byte [player], 'x'
    je .draw_x
    mov byte [rax], 'o'
    ret

.draw_x:
    mov byte [rax], 'x'
    ret

check:
    call check_line
    ret

check_line:
    xor rcx, rcx

.loop:
    cmp rcx, 3
    jge .done_rows

    mov rsi, rcx
    imul rsi, rsi, 3

    call .test_triple
    test al, al
    jnz .win

    inc rcx
    jmp .loop

.done_rows:
    call check_column
    ret

.win:
    mov byte [win_flag], 1
    ret

.test_triple:
    lea rdx, [game_pointer]
    mov rax, [rdx + rsi*8]
    movzx eax, byte [rax]
    cmp al, '_'
    je .fail

    mov r8, rsi
    inc r8
    mov r9, [rdx + r8*8]
    cmp al, byte [r9]
    jne .fail

    inc r8
    mov r9, [rdx + r8*8]
    cmp al, byte [r9]
    jne .fail

    mov al, 1
    ret

.fail:
    xor al, al
    ret

check_column:
    xor rcx, rcx

.loop:
    cmp rcx, 3
    jge .done_cols

    mov rsi, rcx
    call .test_col_triple
    test al, al
    jnz .win

    inc rcx
    jmp .loop

.done_cols:
    call check_diagonal
    ret

.win:
    mov byte [win_flag], 1
    ret

.test_col_triple:
    lea rdx, [game_pointer]
    mov rax, [rdx+rsi*8]
    movzx eax, byte [rax]
    cmp al, '_'
    je .fail

    mov r8, rsi
    add r8, 3
    mov r9, [rdx+r8*8]
    cmp al, byte [r9]
    jne .fail

    add r8, 3
    mov r9, [rdx+r8*8]
    cmp al, byte [r9]
    jne .fail

    mov al, 1
    ret

.fail:
    xor al, al
    ret

check_diagonal:
    mov rsi, 0
    mov r10, 4
    call .test_diag
    test al, al
    jnz .win

    mov rsi, 2
    mov r10, 2
    call .test_diag
    test al, al
    jnz .win

    ret

.win:
    mov byte [win_flag], 1
    ret

.test_diag:
    lea rdx, [game_pointer]
    mov rax, [rdx+rsi*8]
    movzx eax, byte [rax]
    cmp al, '_'
    je .fail

    mov r8, rsi
    add r8, r10
    mov r9, [rdx+r8*8]
    cmp al, byte [r9]
    jne .fail

    add r8, r10
    mov r9, [rdx+r8*8]
    cmp al, byte [r9]
    jne .fail

    mov al, 1
    ret

.fail:
    xor al, al
    ret

game_over:
    call clear_screen

    mov rsi, msg_start
    mov rdx, msg_start_len
    call print

    mov rsi, new_line
    mov rdx, 2
    call print

    mov rsi, game_draw
    mov rdx, game_draw_len
    call print

    mov rsi, msg_over
    mov rdx, msg_over_len
    call print

    lea rsi, [player]
    mov rdx, 1
    call print

    mov rsi, msg_win
    mov rdx, msg_win_len
    call print

    mov rax, sys_exit
    xor rdi, rdi
    syscall

set_game_pointer:
    lea rbx, [game_pointer]
    lea rsi, [game_draw]

    xor rcx, rcx

.loop:
    cmp rcx, 9
    jge .done

    mov al, [rsi]
    cmp al, '_'
    jne .next

    mov [rbx + rcx*8], rsi
    inc rcx

.next:
    inc rsi
    jmp .loop

.done:
    ret

clear_screen:
    push rsi
    push rdx

    mov rax, sys_write
    mov rdi, stdout
    lea rsi, [.cls_seq]
    mov rdx, .cls_len
    syscall

    pop rdx
    pop rsi
    ret

.cls_seq: db 27, '[', '2', 'J', 27, '[', 'H'
.cls_len equ $ - .cls_seq

print:
    mov rax, sys_write
    mov rdi, stdout
    syscall
    ret

read_keyboard:
    mov rax, sys_read
    mov rdi, stdin
    lea rsi, [input_buff]
    mov rdx, 4
    syscall

    mov al, [input_buff]
    ret