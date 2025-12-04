; file: task2.asm
; purpose: ask user for name and number, print welcome message that many times
; author: your name here
; date: 2025-11-11

%include "asm_io.inc"

segment .data
prompt_name db "Please enter your name: ", 0
prompt_num  db "How many times to print (between 50 and 100): ", 0
error_msg   db "Error: number must be between 50 and 100", 10, 0
welcome_msg db "Welcome, ", 0
newline     db 10, 0

segment .bss
name resb 32       ; buffer for name (max 31 chars + null terminator)

segment .text
global asm_main

asm_main:
    enter 0,0
    pusha

    ; Ask for name
    mov eax, prompt_name
    call print_string

    mov esi, name          ; ESI -> buffer start
read_loop:
    call read_char         ; read one character into EAX
    cmp eax, 10            ; newline? (Enter key)
    je  end_name_input
    mov [esi], al
    inc esi
    cmp esi, name + 31     ; limit to 31 chars
    jl  read_loop
end_name_input:
    mov byte [esi], 0      ; null terminator

    ; Ask for number
    mov eax, prompt_num
    call print_string
    call read_int          ; number in EAX
    mov ebx, eax           ; EBX = count

    cmp ebx, 50
    jl  invalid_number
    cmp ebx, 100
    jg  invalid_number

print_loop:
    mov eax, welcome_msg
    call print_string
    mov eax, name
    call print_string
    mov eax, newline
    call print_string
    dec ebx
    jnz print_loop
    jmp done

invalid_number:
    mov eax, error_msg
    call print_string

done:
    popa
    leave
    mov eax, 0
    ret
