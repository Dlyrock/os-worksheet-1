; src/task1.asm
; 32-bit NASM - iki global sayıyı toplayıp sonucu EAX'ta döndüren basit örnek

global asm_main
section .data
    a dd 5        ; ilk sayı
    b dd 7        ; ikinci sayı

section .text
asm_main:
    push ebp
    mov ebp, esp

    mov eax, [a]  ; eax = a
    add eax, [b]  ; eax += b

    mov esp, ebp
    pop ebp
    ret
