; file: task2b.asm
; purpose: initialize array 1..100 and print sum
; author: your name here
; date: 2025-11-11

%include "asm_io.inc"

segment .data
msg_init db "Initializing array 1..100 and summing:", 10, 0
msg_sum  db "The total sum is: ", 0
newline  db 10, 0

segment .bss
arr resd 100       ; 100 integer (4 byte) elements

segment .text
global asm_main

asm_main:
    enter 0,0
    pusha

    mov eax, msg_init
    call print_string

    mov ecx, 1           ; current number = 1
    mov edi, arr         ; EDI points to start of array

fill_loop:
    mov [edi], ecx       ; store ecx into array
    add edi, 4           ; move to next integer
    inc ecx
    cmp ecx, 101         ; stop after 100
    jne fill_loop

    ; now sum the array
    mov edi, arr
    mov ecx, 100
    xor eax, eax         ; accumulator = 0

sum_loop:
    add eax, [edi]
    add edi, 4
    loop sum_loop

    ; print result
    mov ebx, eax         ; save sum in ebx
    mov eax, msg_sum
    call print_string
    mov eax, ebx
    call print_int
    mov eax, newline
    call print_string

    popa
    leave
    mov eax, 0
    ret
