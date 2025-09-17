@echo off
echo Building Intel Assembly application...
echo.
echo Checking for assemblers...

REM Try MASM first
where ml >nul 2>nul
if %errorlevel% equ 0 (
    echo Found MASM (ml.exe)
    echo Assembling with MASM...
    ml /c /coff hello.asm
    if %errorlevel% equ 0 (
        echo Linking...
        link /subsystem:console hello.obj
        if %errorlevel% equ 0 (
            del hello.obj
            echo SUCCESS: hello.exe created!
            goto :end
        )
    )
)

REM Try NASM
where nasm >nul 2>nul
if %errorlevel% equ 0 (
    echo Found NASM
    echo Assembling with NASM...
    nasm -f win32 hello_nasm.asm -o hello_nasm.obj
    if %errorlevel% equ 0 (
        echo Linking with GCC...
        gcc hello_nasm.obj -o hello_nasm.exe
        if %errorlevel% equ 0 (
            del hello_nasm.obj
            echo SUCCESS: hello_nasm.exe created!
            goto :end
        )
    )
)

echo.
echo ERROR: No suitable assembler found!
echo.
echo Please install one of the following:
echo 1. Visual Studio (includes MASM)
echo 2. Windows SDK (includes MASM)
echo 3. NASM from https://www.nasm.us/
echo 4. MinGW-w64 (includes GCC for linking)
echo.
echo Then add the tools to your PATH environment variable.

:end
pause

