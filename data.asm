; ============================================================
; FILE: gnome_example.asm
; ARCH: x86-64 Linux (NASM)
;
; FIXES APPLIED:
;   [FIX 1] "default rel" at top fixes ALL R_X86_64_32S errors
;   [FIX 2] Uses GTK2 via pkg-config instead of old gnome-config
;   [FIX 3] Link via gcc (provides _start), not bare ld
;
; ASSEMBLE:
;   nasm -f elf64 gnome_example.asm -o gnome_example.o
;
; LINK:
;   gcc gnome_example.o $(pkg-config --cflags --libs gtk+-2.0) -o gnome_example
;
; CHECK what GTK version you have:
;   pkg-config --list-all | grep gtk
;
; RUN:
;   ./gnome_example
; ============================================================

; [FIX 1] Makes ALL memory references RIP-relative by default.
; This single line eliminates every R_X86_64_32S error.
default rel

%define NULL  0
%define TRUE  1
%define FALSE 0

section .data
    app_title       db "Gnome Example Program", 0
    btn_text        db "I Want to Quit the Example Program", 0
    quit_question   db "Are you sure you want to quit?", 0
    sig_destroy     db "destroy", 0
    sig_clicked     db "clicked", 0

section .bss
    appPtr          resq 1
    btnQuit         resq 1
    msgbox          resq 1
    buttonClicked   resq 1

section .text
    global main

    extern gtk_init
    extern gtk_window_new
    extern gtk_button_new_with_label
    extern gtk_container_add
    extern gtk_widget_show_all
    extern gtk_signal_connect
    extern gtk_main
    extern gtk_main_quit
    extern gtk_message_dialog_new
    extern gtk_dialog_run
    extern gtk_widget_destroy

; ============================================================
; main
; ============================================================
main:
    push    rbp
    mov     rbp, rsp
    sub     rsp, 32

    mov     [rbp - 8],  rdi        ; save argc
    mov     [rbp - 16], rsi        ; save argv

    ; gtk_init(&argc, &argv)
    lea     rdi, [rbp - 8]
    lea     rsi, [rbp - 16]
    call    gtk_init

    ; appPtr = gtk_window_new(GTK_WINDOW_TOPLEVEL=0)
    mov     rdi, 0
    call    gtk_window_new
    mov     [appPtr], rax

    ; btnQuit = gtk_button_new_with_label(btn_text)
    lea     rdi, [btn_text]
    call    gtk_button_new_with_label
    mov     [btnQuit], rax

    ; gtk_container_add(appPtr, btnQuit)
    mov     rdi, [appPtr]
    mov     rsi, [btnQuit]
    call    gtk_container_add

    ; gtk_widget_show_all(appPtr)
    mov     rdi, [appPtr]
    call    gtk_widget_show_all

    ; connect "destroy" -> destroy_handler
    mov     rdi, [appPtr]
    lea     rsi, [sig_destroy]
    mov     rdx, destroy_handler
    mov     rcx, NULL
    call    gtk_signal_connect

    ; connect "clicked" -> click_handler
    mov     rdi, [btnQuit]
    lea     rsi, [sig_clicked]
    mov     rdx, click_handler
    mov     rcx, NULL
    call    gtk_signal_connect

    ; gtk_main() — blocks until gtk_main_quit() called
    call    gtk_main

    xor     eax, eax
    leave
    ret

; ============================================================
; destroy_handler — window closed → quit event loop
; ============================================================
destroy_handler:
    push    rbp
    mov     rbp, rsp
    call    gtk_main_quit
    xor     eax, eax
    leave
    ret

; ============================================================
; click_handler — button clicked → show "Are you sure?" dialog
;
; GTK response codes:
;   GTK_RESPONSE_YES = -8
;   GTK_RESPONSE_NO  = -9
; ============================================================
click_handler:
    push    rbp
    mov     rbp, rsp
    sub     rsp, 16

    ; gtk_message_dialog_new(parent, flags, type, buttons, msg)
    ;   flags  = 5  (GTK_DIALOG_MODAL | GTK_DIALOG_DESTROY_WITH_PARENT)
    ;   type   = 2  (GTK_MESSAGE_QUESTION)
    ;   buttons= 4  (GTK_BUTTONS_YES_NO)
    mov     rdi, [appPtr]
    mov     rsi, 5
    mov     rdx, 2
    mov     rcx, 4
    lea     r8,  [quit_question]
    call    gtk_message_dialog_new
    mov     [msgbox], rax

    ; gtk_dialog_run(dialog) — blocks until button pressed
    mov     rdi, [msgbox]
    call    gtk_dialog_run
    mov     [buttonClicked], rax

    ; gtk_widget_destroy(dialog) — always clean up
    mov     rdi, [msgbox]
    call    gtk_widget_destroy

    ; if result == GTK_RESPONSE_YES (-8): quit
    mov     rax, [buttonClicked]
    cmp     rax, -8
    jne     .said_no
    call    gtk_main_quit

.said_no:
    xor     eax, eax
    leave
    ret