.MODEL SMALL
.STACK 100H
.DATA 
CRLF DB 0DH, 0AH, '$'
ARR DB 1,3,5,2,9,2,3,14
N DB 8
I DB 0

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV BL, N
    SHR BL, 1
    MOV I, BL
    MOV SI, 0
    MOV BL, N
    MOV BH, 0
    MOV DI, BX
    SUB DI, 1
    WHILE1:
    CMP I, 0
    JE BREAK1
    MOV BL, ARR[SI]
    XCHG BL, ARR[DI]
    MOV ARR[SI], BL
    INC SI
    DEC DI
    DEC I
    JMP WHILE1
    BREAK1: 
    MOV BL, N
    MOV I, BL
    MOV SI, 0
    WHILE2:
    CMP I, 0
    JE BREAK2
    MOV AH, 2
    MOV DL, ARR[SI]
    CMP DL, 10
    JNGE PRINT
    MOV BL, DL
    MOV DL, '1'
    INT 21H
    MOV DL, BL
    SUB DL, 10
    PRINT:
    ADD DL, '0'
    INT 21H 
    MOV DL, ' '
    INT 21H 
    INC SI
    DEC I
    JMP WHILE2
    BREAK2:
    
    RETURN:
    MOV AH,04CH
    INT 21H
MAIN ENDP

END MAIN
