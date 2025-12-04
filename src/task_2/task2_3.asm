; file: task2_3.asm
; purpose: sum a user-specified range within 1..100
; author: your name here
; date: 2025-11-11

%include "asm_io.inc"

segment .data
msg_init    db "Initializing array 1..100...",10,0
msg_prompt1 db "Enter start of range (1-100): ",0
msg_prompt2 db "Enter end of range (1-100): ",0
msg_result  db "Sum of selected range is: ",0
msg_error   db "Error: invalid range!",10,0
newline     db 10,0

segment .bss
arr resd 100     ; array of 100 integers

segment .text
global asm_main

asm_main:
    enter 0,0
    pusha

    mov eax, msg_init
    call print_string

; ------------------------------------------------
; Fill array with numbers 1..100
; ------------------------------------------------
    mov ecx, 1
    mov edi, arr
fill_loop:
    mov [edi], ecx
    add edi, 4
    inc ecx
    cmp ecx, 101
    jne fill_loop

; ------------------------------------------------
; Ask user for range
; ------------------------------------------------
    mov eax, msg_prompt1
    call print_string
    call read_int
    mov ebx, eax       ; start index → EBX

    mov eax, msg_prompt2
    call print_string
    call read_int
    mov edx, eax       ; end index → EDX

; ------------------------------------------------
; Validate input: 1 ≤ start ≤ end ≤ 100
; ------------------------------------------------
    cmp ebx, 1
    jl invalid
    cmp edx, 100
    jg invalid
    cmp ebx, edx
    jg invalid

; ------------------------------------------------
; Sum from start to end
; ------------------------------------------------
    mov esi, arr
    dec ebx
    shl ebx, 2         ; byte offset = (start-1)*4
    add esi, ebx
    mov ecx, edx
    sub ecx, ebx
    shr ecx, 2         ; number of elements = end - start + 1
    inc ecx

    xor eax, eax       ; sum = 0
sum_loop:
    add eax, [esi]
    add esi, 4
    loop sum_loop

    ; print result
    mov ebx, eax
    mov eax, msg_result
    call print_string
    mov eax, ebx
    call print_int
    mov eax, newline
    call print_string
    jmp done

invalid:
    mov eax, msg_error
    call print_string

done:
    popa
    leave
    mov eax, 0
    ret
