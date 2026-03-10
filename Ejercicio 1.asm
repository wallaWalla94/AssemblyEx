title Programa que improme si ya puedes ser vacunado en esta primera fase o no
.model small
.stack
.data

edad db 45
vacsi db 'PUEDES VACUNARTE...','$'
vacno db 'NO ENTRAS EN ESTA FASE...','$'
.code

begin proc far
    mov ax,@data
    mov ds,ax
    mov es,ax
    cmp edad,60
    jae S1
    mov ah,09h
    lea dx,vacno
    int 21h
    jmp S2
    S1:
    mov ah,09h 
    lea dx,vacsi 
    int 21h
    
    S2:
    mov ax,4c00h
    int 21h
    begin endp
end begin