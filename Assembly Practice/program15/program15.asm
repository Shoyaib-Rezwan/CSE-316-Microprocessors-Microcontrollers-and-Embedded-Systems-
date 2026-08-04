.MODEL SMALL
.STACK 100H
.DATA 
CRLF DB 0DH, 0AH, '$'
STR DB 'uyhitnae$'
VC DB 0
CC DB 0
M1 DB 'Vowel Count: $'
M2 DB 'Consonant Count: $'

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV SI, 0
    WHILE1:
    CMP STR[SI], '$'
    JE BREAK1
    CMP STR[SI], 'a'
    JE IFBLOCK
    CMP STR[SI], 'e'
    JE IFBLOCK
    CMP STR[SI], 'i'
    JE IFBLOCK
    CMP STR[SI], 'o'
    JE IFBLOCK
    CMP STR[SI], 'u'
    JE IFBLOCK
    JMP ELSEBLOCK
    IFBLOCK:
    INC VC
    JMP BLOCK
    ELSEBLOCK:
    INC CC
    BLOCK:
    INC SI
    JMP WHILE1
    BREAK1:
    MOV AH, 9
    LEA DX, M1
    INT 21H
    MOV AH, 2
    MOV DL, VC
    ADD DL, '0'
    INT 21H 
    MOV AH, 9
    LEA DX, CRLF
    INT 21H
    MOV AH, 9
    LEA DX, M2
    INT 21H
    MOV AH, 2
    MOV DL, CC
    ADD DL, '0'
    INT 21H
    RETURN:
    MOV AH,04CH
    INT 21H
MAIN ENDP

END MAIN
