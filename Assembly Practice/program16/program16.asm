.MODEL SMALL
.STACK 100H
.DATA 
CRLF DB 0DH, 0AH, '$'
N DB 0
I DB 1
J DB 0
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV N, AL 
    MOV AH, 9
    LEA DX, CRLF
    INT 21H
    WHILE1:
    MOV BL, N
    CMP I, BL
    JG BREAK1
    MOV J, 1
    WHILE2:
    MOV BL, I
    CMP J, BL
    JG BREAK2
    IF1:
    MOV BL, I
    AND BL, 1
    CMP BL, 1
    JNE ELIF1
    MOV BL, J
    AND BL, 1
    CMP BL, 1
    JNE ELIF1
    MOV AH, 2
    MOV DL, J
    ADD DL, '0'
    INT 21H
    JMP BLOCK1
    ELIF1:
    MOV BL, I
    AND BL, 1
    CMP BL, 0
    JNE ELSE1
    MOV BL, J
    AND BL, 1
    CMP BL, 0
    JNE ELSE1
    MOV AH, 2
    MOV DL, J
    ADD DL, '0'
    INT 21H
    JMP BLOCK1
    ELSE1:
    MOV AH, 2
    MOV DL, '*'
    INT 21H
    BLOCK1:
    INC J
    JMP WHILE2
    BREAK2:
    INC I
    MOV AH, 9
    LEA DX, CRLF
    INT 21H
    JMP WHILE1
    BREAK1:
    RETURN:
    MOV AH,04CH
    INT 21H
MAIN ENDP

END MAIN
