# Intel Assembly Windows Application

This project contains a simple Intel Assembly program for Windows that displays "Hello, World!" to the console.

## Files

- `hello.asm` - Main assembly source code
- `build.bat` - Build script for compilation and linking
- `README.md` - This documentation file

## Prerequisites

To build and run this application, you need:

1. **Microsoft Macro Assembler (MASM)** - Available with:
   - Visual Studio (any recent version)
   - Windows SDK
   - Standalone MASM installation

2. **Windows Command Prompt or PowerShell**

## Building the Application

1. Open Command Prompt or PowerShell
2. Navigate to the project directory
3. Run the build script:
   ```
   build.bat
   ```

The build script will:
- Check if MASM is available
- Assemble the source code (`hello.asm`)
- Link the object file to create an executable
- Clean up intermediate files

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

