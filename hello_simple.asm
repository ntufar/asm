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
    errorMsg db "ERROR: Operation failed!", 13, 10, 0
    errorMsgLen dd 25

.code
start:
    ; Get handle to standard output
    push STD_OUTPUT_HANDLE
    call GetStdHandle@4
    mov hStdOut, eax
    cmp eax, -1
    je error_exit

    ; Write message to console
    push 0                    ; lpReserved
    push offset bytesWritten  ; lpNumberOfCharsWritten
    push msgLen               ; nNumberOfCharsToWrite
    push offset msg           ; lpBuffer
    push hStdOut              ; hConsoleOutput
    call WriteConsoleA@20
    test eax, eax
    jz error_exit

    ; Exit program
    push 0
    call ExitProcess@4

error_exit:
    ; Print error message if possible
    mov eax, hStdOut
    cmp eax, -1
    je skip_error_msg

    push 0
    push offset bytesWritten
    push errorMsgLen
    push offset errorMsg
    push eax
    call WriteConsoleA@20

skip_error_msg:
    push 1
    call ExitProcess@4

end start

