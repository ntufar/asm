@echo off
REM build_all.bat - Unified build script for Intel Assembly Windows applications

echo.
echo --- Intel Assembly Project Build Script ---
echo.
echo Select an option to build:
echo   1. Build hello.asm (MASM)
echo   2. Build hello_nasm.asm (NASM + GCC)
echo   3. Build hello_simple.asm (MASM)
echo   4. Exit
echo.

set /p choice="Enter your choice (1-4): "

if "%choice%"=="1" goto :build_hello_masm
if "%choice%"=="2" goto :build_hello_nasm
if "%choice%"=="3" goto :build_hello_simple_masm
if "%choice%"=="4" goto :eof

echo Invalid choice. Please enter a number between 1 and 4.
goto :eof

:build_hello_masm
    echo Building hello.asm with MASM...
    call :check_ml
    if %errorlevel% neq 0 exit /b 1
    ml /c /coff hello.asm
    if %errorlevel% neq 0 (echo MASM assembly failed && exit /b 1)
    link /subsystem:console hello.obj
    if %errorlevel% neq 0 (echo MASM linking failed && exit /b 1)
    del hello.obj
    echo Build successful: hello.exe
    goto :eof

:build_hello_nasm
    echo Building hello_nasm.asm with NASM + GCC...
    call :check_nasm
    if %errorlevel% neq 0 exit /b 1
    call :check_gcc
    if %errorlevel% neq 0 exit /b 1
    nasm -f win32 hello_nasm.asm -o hello_nasm.obj
    if %errorlevel% neq 0 (echo NASM assembly failed && exit /b 1)
    gcc hello_nasm.obj -o hello_nasm.exe
    if %errorlevel% neq 0 (echo GCC linking failed && exit /b 1)
    del hello_nasm.obj
    echo Build successful: hello_nasm.exe
    goto :eof

:build_hello_simple_masm
    echo Building hello_simple.asm with MASM...
    call :check_ml
    if %errorlevel% neq 0 exit /b 1
    ml /c /coff hello_simple.asm
    if %errorlevel% neq 0 (echo MASM assembly failed && exit /b 1)
    link /subsystem:console hello_simple.obj
    if %errorlevel% neq 0 (echo MASM linking failed && exit /b 1)
    del hello_simple.obj
    echo Build successful: hello_simple.exe
    goto :eof

:check_ml
    where ml >nul 2>nul
    if %errorlevel% neq 0 (
        echo Error: Microsoft Macro Assembler (ml.exe) not found in PATH.
        echo Please install Visual Studio or Windows SDK.
        exit /b 1
    )
    exit /b 0

:check_nasm
    where nasm >nul 2>nul
    if %errorlevel% neq 0 (
        echo Error: NASM (nasm.exe) not found in PATH.
        echo Please install NASM from: https://www.nasm.us/
        exit /b 1
    )
    exit /b 0

:check_gcc
    where gcc >nul 2>nul
    if %errorlevel% neq 0 (
        echo Error: GCC not found in PATH.
        echo Please install MinGW-w64 or add GCC to your PATH.
        exit /b 1
    )
    exit /b 0

:eof
echo.
pause