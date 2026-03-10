.model small
.stack
.data
    msj db 13,10, 'Este programa compara dos numeros entre si: $'
    msj1 db 13,10, 'A > B $'
    msj2 db 13,10, 'A < B $'
    msj3 db 13,10, 'A = B $'

.code
inicio:
    mov ax, @data
    mov ds, ax
    mov ax, 1h
    mov bx, 5h
    cmp ax, bx
    lea dx, msj
    call imprimir
    jg esMayor
    jl esMenor
    lea dx, msj3
    call imprimir
    jmp finalizar
    
esMayor:
    lea dx, msj1
    call imprimir
    jmp finalizar

esMenor:
    lea dx, msj2
    call imprimir
    jmp finalizar

imprimir:
    mov ah, 9h
    int 21h
    ret

finalizar:
    mov ah, 4ch
    int 21h

HLT