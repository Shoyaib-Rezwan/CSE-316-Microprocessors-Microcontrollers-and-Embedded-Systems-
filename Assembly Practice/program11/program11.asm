.STACK 100H
.DATA
    CRLF DB 0DH,0AH,'$'
.CODE
MAIN PROC
    MOV AX, @DATA    
    MOV DS, AX
    MOV AH, 1
    INT 21H
    SUB AL, '0'
    XOR CX,CX
    MOV CL, AL
    MOV AH,9
    LEA DX,CRLF
    INT 21H
    MOV BL,0  
    WHILE_:
        MOV AL,CL
        INC BL
        WHILE2:
            MOV AH, 2
            MOV DL, '#'
            MOV BH, AL
            INT 21H
            MOV AL, BH
            DEC AL
            JNZ WHILE2
        MOV AL,1  
        WHILE3:
            MOV AH, 2
            MOV DL,AL
            ADD DL, '0'
            MOV BH, AL
            INT 21H
            MOV AL, BH
            INC AL
            CMP AL, BL
            JLE WHILE3
        MOV AH,9
        LEA DX,CRLF
        INT 21H       
        LOOP WHILE_
              
    RETURN:
        
        MOV AH,4CH
        INT 21H
MAIN ENDP
END MAIN
            
    
    
