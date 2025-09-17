# Build Instructions for Intel Assembly Application

Since the automated build script isn't working in the current environment, here are manual instructions to build the assembly program:

## Option 1: Using MASM (Microsoft Macro Assembler)

If you have Visual Studio or Windows SDK installed:

```cmd
REM Assemble the source
ml /c /coff hello.asm

REM Link the object file
link /subsystem:console hello.obj

REM Clean up
del hello.obj
```

## Option 2: Using NASM

If you have NASM installed:

```cmd
REM Assemble the source
nasm -f win32 hello_nasm.asm -o hello_nasm.obj

REM Link with GCC
gcc hello_nasm.obj -o hello_nasm.exe

REM Clean up
del hello_nasm.obj
```

## Option 3: Using Simple Version

For the simplified version:

```cmd
REM Assemble
ml /c /coff hello_simple.asm

REM Link
link /subsystem:console hello_simple.obj

REM Clean up
del hello_simple.obj
```

## Prerequisites

You need one of the following:

1. **Visual Studio** (any recent version) - includes MASM
2. **Windows SDK** - includes MASM
3. **NASM** - download from https://www.nasm.us/
4. **MinGW-w64** - for GCC linker

## Running the Program

After successful build, run:
```
hello.exe
```
or
```
hello_nasm.exe
```
or
```
hello_simple.exe
```

## Troubleshooting

- Make sure the assembler is in your PATH
- Use Command Prompt (not PowerShell) for MASM
- Ensure you're in the correct directory
- Check that all files are present

## Files Created

- `hello.asm` - MASM version with includes
- `hello_nasm.asm` - NASM version
- `hello_simple.asm` - Simplified MASM version
- `build.bat` - MASM build script
- `build_nasm.bat` - NASM build script
- `simple_build.bat` - Universal build script

