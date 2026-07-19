TITLE PGM10: ARRAY SORTED CHECKER 
.STACK 100H
.DATA
    ARRAY DW 10, 20, 30, 25, 40
    LEN DW 5
    MSG1 DB 'Descending$'
    MSG2 DB 'Ascending$'
    MSG3 DB 'Not Sorted$'
    CRLF DB 0DH,0AH,'$'
.CODE
MAIN PROC
    MOV AX, @DATA    
    MOV DS, AX
    MOV CX, LEN
    JCXZ RETURN
    CMP CX,1
    JE PRINT1
    XOR AX, AX ; AX=ASCENDING
    XOR DX, DX ; DX=DESCENDING
    DEC CX 
    XOR SI, SI
    WHILE_:
        MOV BX, ARRAY[SI]
        ADD SI, 2
        CMP BX, ARRAY[SI]
        JL ASCENDING
        JG DESCENDING
        JE LOOP_WHILE
        ASCENDING:
            MOV AX, 1
            JMP LOOP_WHILE
        DESCENDING:
            MOV DX,1
        LOOP_WHILE:
            LOOP WHILE_               
    CMP AX, 0
    JE PRINT1
    CMP DX, 0
    JE PRINT2
    JMP PRINT3
    
    PRINT1:
    MOV AH,9
    LEA DX, MSG1
    INT 21H
    JMP RETURN
     
    PRINT2:
    MOV AH,9
    LEA DX, MSG2
    INT 21H
    JMP RETURN
    
    PRINT3:
    MOV AH,9
    LEA DX, MSG3
    INT 21H
    JMP RETURN
               
    RETURN:
        
        MOV AH,4CH
        INT 21H
MAIN ENDP
END MAIN
            
    
    
