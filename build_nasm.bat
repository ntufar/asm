@echo off
REM build_nasm.bat - Build script for NASM Assembly Windows application
REM This script compiles and links the assembly code using NASM

echo Building NASM Assembly application...

REM Check if NASM is available
where nasm >nul 2>nul
if %errorlevel% neq 0 (
    echo Error: NASM (nasm.exe) not found in PATH
    echo Please install NASM from: https://www.nasm.us/
    echo Or add NASM to your PATH environment variable
    pause
    exit /b 1
)

REM Check if GCC is available for linking
where gcc >nul 2>nul
if %errorlevel% neq 0 (
    echo Error: GCC not found in PATH
    echo Please install MinGW-w64 or add GCC to your PATH
    pause
    exit /b 1
)

REM Assemble the source file
echo Assembling hello_nasm.asm...
nasm -f win32 hello_nasm.asm -o hello_nasm.obj
if %errorlevel% neq 0 (
    echo Error: Assembly failed
    pause
    exit /b 1
)

REM Link the object file
echo Linking hello_nasm.obj...
gcc hello_nasm.obj -o hello_nasm.exe
if %errorlevel% neq 0 (
    echo Error: Linking failed
    pause
    exit /b 1
)

REM Clean up intermediate files
del hello_nasm.obj

echo Build successful! Executable created: hello_nasm.exe
echo.
echo To run the program, type: hello_nasm.exe
pause

