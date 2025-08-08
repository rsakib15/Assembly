section .data
nums times 10 dd 0

section .text
global _start
_start:
    mov dword [nums], 0
    mov dword [nums+4], 1
    mov ecx, 8
    mov esi, nums
    add esi, 8
    mov eax, 0
    mov ebx, 1
fib:
    mov edx, eax
    add eax, ebx
    mov ebx, edx
    mov [esi], eax
    add esi, 4
    loop fib
    mov eax, 1
    xor ebx, ebx
    int 0x80
