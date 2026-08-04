.MODEL SMALL
.STACK 100H
.DATA 
CRLF DB 0DH, 0AH, '$'
N DB 0
ARR DB 100 DUP(?) 
I DB 0
M DB 0
P DB 0
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV N, AL
    MOV BL, N
    MOV I, BL
    MOV SI, 0
    WHILE1:
    CMP I, 0
    JE BREAK1
    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV ARR[SI], AL
    INC SI
    DEC I
    JMP WHILE1
    BREAK1:
    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV M, AL
    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV P, AL
    MOV BL,N
    MOV I, BL
    MOV SI, 0
    WHILE2:
    CMP I, 0
    JE BREAK2
    IF1:
    MOV BL, M
    CMP ARR[SI], BL
    JNE BLOCK1
    MOV BL, P
    MOV ARR[SI], BL
    BLOCK1:
    DEC I
    INC SI
    JMP WHILE2
    BREAK2:
    MOV BL, N
    MOV I, BL
    MOV SI, 0 
    MOV AH, 9
    LEA DX, CRLF
    INT 21H
    WHILE3:
    CMP I, 0
    JE BREAK3
    MOV AH, 2
    MOV DL, ARR[SI]
    ADD DL, '0'
    INT 21H
    MOV DL, ' '
    INT 21H
    INC SI
    DEC I
    JMP WHILE3
    BREAK3:
    RETURN:
    MOV AH,04CH
    INT 21H          
MAIN ENDP

END MAIN
