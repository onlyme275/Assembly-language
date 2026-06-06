default rel

section .data
    error_no_arg db "[Error-001] No file provided", 10, 0
    error_open   db "[Error-002] Failed to open file", 10, 0
    error_read   db "[Error-003] Failed to read file", 10, 0
    error_empty  db "[Error-004] File is empty", 10, 0

    msg_success db "File read successfully", 10, 0
    msg_bytes   db "Bytes read: ", 0
    msg_newline db 10, 0
    msg_content db "[Contents]", 10, 0

    MAX_BUFFER_SIZE equ 4096

    SYS_READ  equ 0
    SYS_WRITE equ 1
    SYS_OPEN  equ 2
    SYS_CLOSE equ 3
    SYS_EXIT  equ 60

    O_RDONLY equ 0
    STDOUT equ 1
    STDERR equ 2

section .bss
    buffer resb MAX_BUFFER_SIZE
    fd resq 1
    num_buff resb 32

section .text
    global _start

_start:
    ; check argc
    mov rax, [rsp]
    cmp rax, 2
    jl no_arg

    ; open file
    mov rdi, [rsp+16]   ; filename
    mov rsi, O_RDONLY
    mov rax, SYS_OPEN
    syscall

    cmp rax, 0
    jl open_fail

    mov [fd], rax

    ; read file
    mov rdi, rax
    mov rsi, buffer
    mov rdx, MAX_BUFFER_SIZE
    mov rax, SYS_READ
    syscall

    cmp rax, 0
    je empty_file
    jl read_fail

    mov rbx, rax   ; store bytes read

    ; print success
    mov rsi, msg_success
    call print_string

    ; print "Bytes read: "
    mov rsi, msg_bytes
    call print_string

    ; print number
    mov rax, rbx
    call print_number

    mov rsi, msg_newline
    call print_string

    ; print contents label
    mov rsi, msg_content
    call print_string

    ; print file content
    mov rdi, STDOUT
    mov rsi, buffer
    mov rdx, rbx
    mov rax, SYS_WRITE
    syscall

    ; newline
    mov rsi, msg_newline
    call print_string

    ; close file
    mov rdi, [fd]
    mov rax, SYS_CLOSE
    syscall

    ; exit success
    mov rax, SYS_EXIT
    xor rdi, rdi
    syscall

; ---------------- ERRORS ----------------

no_arg:
    mov rsi, error_no_arg
    call print_stderr
    jmp exit_fail

open_fail:
    mov rsi, error_open
    call print_stderr
    jmp exit_fail

read_fail:
    mov rsi, error_read
    call print_stderr
    jmp exit_fail

empty_file:
    mov rsi, error_empty
    call print_stderr

exit_fail:
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

; ---------------- FUNCTIONS ----------------

print_string:
    push rsi
    call strlen
    mov rdx, rax
    pop rsi
    mov rdi, STDOUT
    mov rax, SYS_WRITE
    syscall
    ret

print_stderr:
    push rsi
    call strlen
    mov rdx, rax
    pop rsi
    mov rdi, STDERR
    mov rax, SYS_WRITE
    syscall
    ret

strlen:
    xor rax, rax
.loop:
    cmp byte [rsi + rax], 0
    je .done
    inc rax
    jmp .loop
.done:
    ret

print_number:
    push rbx
    push rcx
    push rdx
    push rsi

    mov rbx, 10
    lea rsi, [num_buff + 31]
    mov byte [rsi], 0

.convert:
    xor rdx, rdx
    div rbx
    add dl, '0'
    dec rsi
    mov [rsi], dl
    test rax, rax
    jnz .convert

    push rsi
    call strlen
    mov rdx, rax
    pop rsi

    mov rdi, STDOUT
    mov rax, SYS_WRITE
    syscall

    pop rsi
    pop rdx
    pop rcx
    pop rbx
    ret

    