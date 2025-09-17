; hello_nasm.asm - A simple Windows console application using NASM
; This program displays "Hello, World!" to the console using Windows API

section .data
    msg db "Hello, World!", 13, 10, 0    ; Message with carriage return and line feed
    msgLen equ $ - msg - 1               ; Calculate message length (excluding null terminator)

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
    
    ; Write the message to console
    push 0                               ; lpReserved (NULL)
    push bytesWritten                    ; lpNumberOfCharsWritten
    push msgLen                          ; nNumberOfCharsToWrite
    push msg                             ; lpBuffer
    push dword [hStdOut]                 ; hConsoleOutput
    call WriteConsoleA
    
    ; Exit the program
    push 0                               ; uExitCode
    call ExitProcess

