; hello_simple.asm - Simple Intel Assembly program for Windows
; This version uses minimal dependencies and should work with most assemblers

.386
.model flat, stdcall
option casemap:none

; Windows API constants
STD_OUTPUT_HANDLE equ -11

; External Windows API functions
extern GetStdHandle@4:near
extern WriteConsoleA@20:near
extern ExitProcess@4:near

.data
    msg db "Hello, World!", 13, 10, 0
    msgLen dd 14
    hStdOut dd 0
    bytesWritten dd 0

.code
start:
    ; Get handle to standard output
    push STD_OUTPUT_HANDLE
    call GetStdHandle@4
    mov hStdOut, eax
    
    ; Write message to console
    push 0                    ; lpReserved
    push offset bytesWritten  ; lpNumberOfCharsWritten
    push msgLen               ; nNumberOfCharsToWrite
    push offset msg           ; lpBuffer
    push hStdOut              ; hConsoleOutput
    call WriteConsoleA@20
    
    ; Exit program
    push 0
    call ExitProcess@4

end start

