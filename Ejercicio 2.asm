;Este programa realiza operaciones aritmeticas (SUMA, RESTA) entre dos numeros enteros positivos

org 100h           ;inicio de programa

include 'emu8086.inc' ;Incluye funciones de libreria emu8086
DEFINE_SCAN_NUM
DEFINE_PRINT_STRING
DEFINE_PRINT_NUM
DEFINE_PRINT_NUM_UNS

jmp inicio         ;salta a etiqueta inicio

texto db 10,13,'CARLOS LOYA PONCE DE LEON'
db 13,10,'ENTREGABLE 2'
db 13,10,13,10,'Digite el Primer Numero: $'
texto2 db 13,10,13,10,'Digite el Segundo Numero: $'
texto3 db 13,10,13,10,'La Suma es: $'
texto4 db 13,10,13,10,'La Resta es: $'
texto5 db 13,10,13,10,'La Multiplicacion es: $'
texto6 db 13,10,13,10,'La Division es: $'
texto7 db 13,10,13,10,'El Modulo es: $'

num1 dw ?          ;variable 1 de 2 bytes
num2 dw ?          ;variable 2, el simbolo ? es para indicar que no se inicializan con valor alguno

inicio:

mov ah,09          ;instruccion para imprimir en pantalla
lea dx,texto       ;carga cadena de texto1 en dx
int 21h            ;interrupcion pantalla

call SCAN_NUM      ;Llama Funcion SCAN_NUM que toma numero de teclado; el valor se guarda en ax
mov num1,cx        ;mueve numero a variable num1

mov ah,09          ;interrupcion para imprimir en pantalla
lea dx,texto2      ;carga cadena de texto2 en dx
int 21h

call SCAN_NUM      ;Llama Funcion SCAN_NUM que toma numero de teclado; el valor se guarda en ax
mov num2,cx        ;mueve numero a variable num2

mov ah,09
lea dx,texto3
int 21h

mov ax,num1        ;mueve primer numero digitado a ax
add ax,num2        ;suma los numeros digitado, queda almacenado en ax
call PRINT_NUM

mov ah,09
lea dx,texto4
int 21h

mov ax,num1        ;mueve primer numero digitado a ax
sub ax,num2        ;resta el 2do del 1er numero, queda almacenado en ax
call PRINT_NUM 

mov ah,09
lea dx,texto5
int 21h

mov ax,num1        ;mueve primer numero digitado a ax
mul num2           ;multiplica 1er y 2do, queda almacenado en ax
call PRINT_NUM

mov ah,09
lea dx,texto6
int 21h

mov ax,num1     ;mueve primer numero digitado a ax
mov bx, num2    ;mueve primer numero digitado a bx
cmp bx, 0       ;compara para evitar division entre 0
je  fin_div     ; evita /0 si quieres, o imprime mensaje de error
xor dx, dx
div bx          ; AX = cociente, DX = residuo
call PRINT_NUM
fin_div:
mov ah,09
lea dx,texto7
int 21h

mov ax,num1     ;mueve primer numero digitado a ax
mov bx, num2    ;mueve primer numero digitado a bx
cmp bx, 0       ;compara para evitar division entre 0
je  fin_div2     ; evita /0 si quieres, o imprime mensaje de error
xor dx, dx
div bx
mov ax,dx          ;mueve el residuo de la division anterior a ax
call PRINT_NUM
fin_div2:

ret
