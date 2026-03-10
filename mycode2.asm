
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.model small
.stack 100
.data
.code
.startup
mov cx,00h

repite:
mov dl,cl
inc cl
add dl,30h
mov ah, 02h
int 21h
cmp cl,10
je salir
jne repite
salir:
.exit
end

ret




