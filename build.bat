@echo off
REM build.bat - Build script for Intel Assembly Windows application
REM This script compiles and links the assembly code using MASM

echo Building Intel Assembly application...

REM Check if MASM is available
where ml >nul 2>nul
if %errorlevel% neq 0 (
    echo Error: Microsoft Macro Assembler (ml.exe) not found in PATH
    echo Please install Visual Studio or Windows SDK
    echo Or add MASM to your PATH environment variable
    pause
    exit /b 1
)

REM Assemble the source file
echo Assembling hello.asm...
ml /c /coff hello.asm
if %errorlevel% neq 0 (
    echo Error: Assembly failed
    pause
    exit /b 1
)

REM Link the object file
echo Linking hello.obj...
link /subsystem:console hello.obj
if %errorlevel% neq 0 (
    echo Error: Linking failed
    pause
    exit /b 1
)

REM Clean up intermediate files
del hello.obj

echo Build successful! Executable created: hello.exe
echo.
echo To run the program, type: hello.exe
pause

