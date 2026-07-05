TITLE PGM8: REVERSE OF ELEMENTS IN ARRAY
.MODEL SMALL
.STACK 100H
.DATA 
    W DW 1H
    LEN DW 1
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    LEA SI, W   ; SI=&W
    MOV BX, LEN ; BX=N
    MOV CX, BX  ; CX=N
    SHR CX, 1  ;CX=N/2
    DEC BX
    SHL BX, 1   ; BX= 2*(N-1)
    MOV DI, BX  ; DI=2*(N-1)
    ADD DI, SI  ; DI=&W+2*(N-1) 
    JCXZ RETURN
    REVERSELOOP:
        MOV AX, [SI]    ;AX=W[0]
        XCHG AX, [DI]   ; AX=W[N-1], [DI]=W[0]
        MOV [SI], AX    ;W[0]=W[N-1]
        ADD SI,2
        SUB DI,2
        LOOP REVERSELOOP
    RETURN:
    MOV AH, 04CH
    INT 21H
     
MAIN ENDP
END MAIN
    
    
