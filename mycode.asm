;NUESTRO PRIMER PROGRAMA
.model small
.stack
.data
    mensaje db 13, 10, 'CARLOS LOYA $'
    mensaje2 db 13, 10, 'ING EN SOFTWARE Y REDES $'
.code
    inicio:
        mov ax, @data
        mov ds, ax
        lea dx, mensaje
        mov ah, 9h
        int 21h
        lea dx,mensaje2
        mov ah, 9h
        int 21h
     end inicio