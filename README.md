# Intel Assembly Windows Application

This project contains a simple Intel Assembly program for Windows that displays "Hello, World!" to the console.

## Files

- `hello.asm` - MASM assembly source code
- `hello_nasm.asm` - NASM assembly source code
- `hello_simple.asm` - Simplified MASM assembly source code
- `build_all.bat` - Unified build script for all assembly files
- `README.md` - This documentation file

## Prerequisites

To build and run this application, you may need:

1.  **Microsoft Macro Assembler (MASM)** - Available with:
    *   Visual Studio (any recent version)
    *   Windows SDK
    *   Standalone MASM installation
2.  **NASM (Netwide Assembler)** - Download from [https://www.nasm.us/](https://www.nasm.us/)
3.  **GCC (GNU Compiler Collection)** - For linking NASM output (e.g., from MinGW-w64)
4.  **Windows Command Prompt or PowerShell**

## Building the Application

1.  Open Command Prompt or PowerShell.
2.  Navigate to the project directory.
3.  Run the unified build script:
    ```
    build_all.bat
    ```
4.  Follow the on-screen prompts to select which assembly file you wish to build. The script will automatically detect the necessary tools (MASM, NASM, GCC) and guide you if any are missing.

The `build_all.bat` script will:
*   Present options for building `hello.asm` (MASM), `hello_nasm.asm` (NASM + GCC), or `hello_simple.asm` (MASM).
*   Check for the availability of `ml.exe` (MASM), `nasm.exe` (NASM), and `gcc.exe`.
*   Assemble and link the selected source code.
*   Clean up intermediate object files.
*   Report success or failure.


## Running the Application

After successful build, run the executable:
```
hello.exe
```

## Code Explanation

The assembly program demonstrates:

- **Memory Model**: Uses flat memory model with stdcall calling convention
- **Windows API**: Uses `GetStdHandle` and `WriteConsole` for console output
- **Data Section**: Defines the message string and variables
- **Code Section**: Contains the main program logic

### Key Components:

1. **Data Section** (`.data`):
   - `msg`: The "Hello, World!" message string
   - `msgLen`: Calculated length of the message
   - `hStdOut`: Handle to standard output
   - `bytesWritten`: Number of bytes written by WriteConsole

2. **Code Section** (`.code`):
   - Gets handle to standard output
   - Writes message to console
   - Exits the program

## Troubleshooting

### MASM Not Found
If you get "Microsoft Macro Assembler (ml.exe) not found":
- Install Visual Studio Community (free)
- Or install Windows SDK
- Or add MASM to your PATH environment variable

### Build Errors
- Ensure you're running the build script from the correct directory
- Check that all files are present
- Verify MASM installation

## Learning Resources

- [Microsoft MASM Documentation](https://docs.microsoft.com/en-us/cpp/assembler/masm/)
- [Intel Assembly Language Reference](https://software.intel.com/content/www/us/en/develop/articles/intel-sdm.html)
- [Windows API Documentation](https://docs.microsoft.com/en-us/windows/win32/api/)

