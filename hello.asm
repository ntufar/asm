; hello.asm - A simple Windows console application in Intel Assembly
; This program displays "Hello, World!" to the console using Windows API

.386                    ; Use 80386 instruction set
.model flat, stdcall    ; Use flat memory model with stdcall calling convention
option casemap:none     ; Case sensitive

; Include Windows API definitions
include windows.inc
include kernel32.inc
include user32.inc

; Include library files
includelib kernel32.lib
includelib user32.lib

.data
    ; Define our message string
    msg db "Hello, World!", 0dh, 0ah, 0    ; Message with carriage return and line feed
    msgLen dd $ - msg - 1                  ; Calculate message length (excluding null terminator)
    
    ; Console handles
    hStdOut dd ?                           ; Handle to standard output
    bytesWritten dd ?                      ; Number of bytes written

    errorMsg db "ERROR: Operation failed!", 0dh, 0ah, 0
    errorMsgLen dd $ - errorMsg - 1

.code
start:
    ; Get handle to standard output
    invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hStdOut, eax
    cmp eax, INVALID_HANDLE_VALUE
    je error_exit

    ; Write the message to console
    invoke WriteConsole, hStdOut, offset msg, msgLen, offset bytesWritten, 0
    test eax, eax
    jz error_exit

    ; Exit the program
    invoke ExitProcess, 0

error_exit:
    ; Print error message (fallback: use WriteConsole if possible)
    mov eax, hStdOut
    cmp eax, INVALID_HANDLE_VALUE
    je skip_error_msg
    mov edx, offset errorMsg
    mov ecx, errorMsgLen
    invoke WriteConsole, hStdOut, edx, ecx, offset bytesWritten, 0

skip_error_msg:
    invoke ExitProcess, 1

end start

