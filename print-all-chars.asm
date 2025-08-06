section .data
    newline db 0xA

section .bss
    char resb 1

section .text
    global _start

_start:
    mov ecx, 32

print_loop:
    cmp ecx, 127
    jge end_program

    mov al, cl
    mov [char], al

    mov eax, 4
    mov ebx, 1
    mov ecx, char
    mov edx, 1
    int 0x80

    inc ecx
    jmp print_loop

end_program:
    mov eax, 1
    xor ebx, ebx
    int 0x80
