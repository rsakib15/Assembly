# Assembly Language Exercises (x86 NASM - Linux)

This repository contains a collection of assembly language exercises written in **x86 NASM syntax** for Linux (32-bit). The purpose of this project is to explore and understand low-level programming concepts, including memory management, CPU instructions, system call interactions, data manipulation, and algorithm implementation in assembly.

## Table of Contents
- [Project Overview](#project-overview)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
  - [Build & Run](#build--run)
- [Usage](#usage)
- [Examples](#examples)
- [Contributing](#contributing)
- [License](#license)

## Project Overview
This repository serves as a learning resource for developers interested in low-level programming using x86 assembly language on Linux. Each exercise focuses on specific assembly programming concepts, such as:
- Manipulating registers and memory
- Using Linux system calls (syscalls)
- Implementing basic algorithms (e.g., sorting, searching)
- Understanding stack operations and function calls
- Optimizing code for performance

The exercises are designed to be beginner-friendly yet challenging enough to deepen your understanding of computer architecture and low-level programming.

## Getting Started

### Prerequisites
To compile and run the exercises, ensure you have the following installed:
- **NASM** (Netwide Assembler) - for assembling the `.asm` files
- **Linux** (32-bit or 64-bit with multilib support) - for running the programs
- **GNU `ld` linker** - for linking object files into executables
- Optional: **gdb** for debugging assembly programs

### Installation
1. Install NASM on your Linux system:
   ```bash
   sudo apt install nasm    # Debian/Ubuntu
   sudo dnf install nasm    # Fedora
   sudo pacman -S nasm      # Arch Linux
   ```
2. If on a 64-bit system, ensure 32-bit support is enabled:
   ```bash
   sudo apt install gcc-multilib    # Debian/Ubuntu
   sudo dnf install glibc-devel.i686    # Fedora
   ```
3. Verify NASM installation:
   ```bash
   nasm --version
   ```

### Build & Run
To compile and execute an assembly program:
```bash
# Assemble the .asm file into an object file (ELF 32-bit format)
nasm -f elf32 filename.asm -o filename.o

# Link the object file to create an executable
ld -m elf_i386 filename.o -o filename

# Run the executable
./filename
```

**Notes**:
- Ensure the `.asm` file defines a `_start` label as the entry point.
- Use `chmod +x filename` if you encounter permission issues.
- For debugging, run `gdb ./filename` and use commands like `break _start`, `run`, and `stepi`.

## Usage
Each exercise is contained in its own `.asm` file with comments explaining the code's functionality. To run an exercise:
1. Clone this repository:
   ```bash
   git clone https://github.com/rsakib15/assembly-exercises.git
   cd assembly-exercises
   ```
2. Navigate to the desired exercise folder and follow the [Build & Run](#build--run) instructions.

## Examples
Below is a simple example of an assembly program that prints "Hello, World!" to the console using a Linux syscall:

```nasm
section .data
    message db 'Hello, World!', 0xa  ; Message with newline
    len equ $ - message             ; Length of message

section .text
    global _start

_start:
    ; Syscall: write(1, message, len)
    mov eax, 4         ; Syscall number for write
    mov ebx, 1         ; File descriptor 1 (stdout)
    mov ecx, message    ; Pointer to message
    mov edx, len       ; Message length
    int 0x80           ; Call kernel

    ; Syscall: exit(0)
    mov eax, 1         ; Syscall number for exit
    mov ebx, 0         ; Exit status 0
    int 0x80           ; Call kernel
```

Save this as `hello.asm`, then follow the [Build & Run](#build--run) steps to execute it.

## Contributing
Contributions are welcome! To contribute:
1. Fork this repository.
2. Create a new branch (`git checkout -b feature/your-feature`).
3. Add your exercise or improvement.
4. Ensure the code is well-documented with comments.
5. Submit a pull request with a clear description of your changes.

Please adhere to the following guidelines:
- Use x86 NASM syntax for Linux (32-bit).
- Include a brief description of the exercise in the file's comments.
- Test your code before submitting.

## License
This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
