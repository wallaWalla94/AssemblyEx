.model
.stack
.data
.code

main proc

    MOV ah, 1
    int 21h

    AND AL, 0DFh
    MOV DL, AL
    MOV AH, 2
    INT 21h
    HLT

main endp
end main