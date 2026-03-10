org 100h

jmp start

msg1 db 'Enter first digit (0-9): $'
msg2 db 0Dh,0Ah, 'Enter operator (+,-,*,/): $'
msg3 db 0Dh,0Ah, 'Enter second digit (0-9): $'
msgR db 0Dh,0Ah, 'Result: $'
msgE db 0Dh,0Ah, 'Invalid operator.$'

num1 db ?
num2 db ?
op   db ?

start:
    ; show first message
    lea dx, msg1
    mov ah, 09h
    int 21h

    ; read first digit
    mov ah, 01h
    int 21h
    sub al, '0'
    mov num1, al

    ; show second message
    lea dx, msg2
    mov ah, 09h
    int 21h

    ; read operator
    mov ah, 01h
    int 21h
    mov op, al

    ; show third message
    lea dx, msg3
    mov ah, 09h
    int 21h

    ; read second digit
    mov ah, 01h
    int 21h
    sub al, '0'
    mov num2, al

    ; new line + Result text
    lea dx, msgR
    mov ah, 09h
    int 21h

    ; decide operation
    mov al, op
    cmp al, '+'
    je addition
    cmp al, '-'
    je subtraction
    cmp al, '*'
    je multiplication
    cmp al, '/'
    je division

    ; invalid operator
    lea dx, msgE
    mov ah, 09h
    int 21h
    jmp finish

addition:
    mov al, num1
    add al, num2
    jmp print_result

subtraction:
    mov al, num1
    sub al, num2
    jmp print_result

multiplication:
    mov al, num1
    mov bl, num2
    mul bl
    jmp print_result

division:
    mov al, num1
    mov ah, 0
    mov bl, num2
    div bl
    jmp print_result

print_result:
    ; assumes result is one digit only
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

finish:
    mov ah, 4Ch
    int 21h