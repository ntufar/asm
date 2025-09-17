; hello_nasm.asm - A simple Windows console application using NASM
; This program displays "Hello, World!" to the console using Windows API

section .data
    msg db "Hello, World!", 13, 10, 0    ; Message with carriage return and line feed
    msgLen equ $ - msg - 1               ; Calculate message length (excluding null terminator)
    errorMsg db "ERROR: Operation failed!", 13, 10, 0
    errorMsgLen equ $ - errorMsg - 1

section .bss
    hStdOut resd 1                       ; Handle to standard output
    bytesWritten resd 1                  ; Number of bytes written

section .text
    global _start
    extern GetStdHandle, WriteConsoleA, ExitProcess

_start:
    ; Get handle to standard output (STD_OUTPUT_HANDLE = -11)
    push -11
    call GetStdHandle
    mov [hStdOut], eax
    cmp eax, -1
    je error_exit
    ; Write the message to console
    push 0
    push bytesWritten
    push msgLen
    push msg
    push dword [hStdOut]
    call WriteConsoleA
    test eax, eax
    jz error_exit
    ; Exit the program
    push 0
    call ExitProcess

error_exit:
    ; Print error message if possible
    mov eax, [hStdOut]
    cmp eax, -1
    je skip_error_msg
    push 0
    push bytesWritten
    push errorMsgLen
    push errorMsg
    push eax
    call WriteConsoleA
skip_error_msg:
    push 1
    call ExitProcess

