; Check whether a number is zero or nonzero

.MODEL SMALL
.STACK 100H
.DATA
    num DB 0
    msgZero DB 'Zero$'
    msgNonzero DB 'Nonzero$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, num
    CMP AL, 0
    JE IS_ZERO

IS_NONZERO:
    LEA DX, msgNonzero
    MOV AH, 9
    INT 21H
    JMP EXIT

IS_ZERO:
    LEA DX, msgZero
    MOV AH, 9
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
