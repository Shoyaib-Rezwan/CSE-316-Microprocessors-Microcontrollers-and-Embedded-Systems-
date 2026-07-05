TITLE PGM6: PRINT THE 1ST AND LAST CAPITALS IN AN INPUT LINE
.MODEL SMALL
.STACK 100H
.DATA
    MSG1 DB "Type a line of text: $"   
    MSG2 DB "First capital character: $"
    MSG3 DB "Last capital character: $" 
    MSG4 DB "No capital letters: $"
.CODE
MAIN PROC
    ;INITIALIZE DS           
    MOV AX,@DATA
    MOV DS, AX
    MOV BX,0 
    ;PROMT
    MOV AH, 9
    LEA DX, MSG1
    INT 21H
    MOV BH,'a'
    MOV AH,1
    START_LOOP:
        INT 21H
        CMP AL, 0DH
        JE END_LOOP
        CMP AL, 'A'
        JB START_LOOP
        CMP AL, 'Z'
        JA  START_LOOP
        CMP BH, 'a'
        JNE LAST
        MOV BH,AL
        LAST:
            MOV BL, AL
            JMP START_LOOP
    END_LOOP:
    ;print
    MOV AH, 2
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    CMP BH, 'a'
    JE NO_CHAR
    MOV AH,2
    MOV DL, BH
    INT 21H
    MOV DL, ' '
    INT 21H
    MOV AH, 9
    LEA DX, MSG3
    INT 21H
    MOV AH,2
    MOV DL, BL
    INT 21H
    JMP RETURN
    NO_CHAR:
        MOV AH, 9
        LEA DX, MSG4
        INT 21H
        MOV AH,2
        MOV DL, ' '
        INT 21H
        MOV AH, 9
        LEA DX, MSG3
        INT 21H
        MOV AH, 9
        LEA DX, MSG4
        INT 21H
     RETURN:
    ;RETURN CONTROL
    MOV AH,4CH
    INT 21H
MAIN ENDP
END MAIN
