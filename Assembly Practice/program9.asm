TITLE PGM9: CONVERT LOWER TO UPPERCASE
.MODEL SMALL
.STACK 100H
.DATA 
    MSG DB 'I am Md. Shoyaib Rezwan$'
    LEN DB 23 
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX 
    MOV CX, 0
    MOV CL, LEN
    JCXZ RETURN
    XOR SI,SI
    CONVERT:
        CMP MSG[SI],'a'
        JL LOOPBACK
        CMP MSG[SI], 'z'
        JG LOOPBACK
        SUB MSG[SI], 20H
    LOOPBACK:     
        INC SI
        LOOP CONVERT
    PRINT:
        MOV AH, 9
        LEA DX, MSG
        INT 21H
    RETURN:
        MOV AH, 04CH
        INT 21H 
              
MAIN ENDP
END MAIN       
    
    
