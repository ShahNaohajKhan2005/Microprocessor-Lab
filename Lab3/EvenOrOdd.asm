; Check whether a number is even or odd

.MODEL SMALL
.STACK 100H
.DATA
    num DB 12
    msgEven DB 'Even number$'
    msgOdd DB 'Odd number$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, num
    TEST AL, 1
    JNZ ODD_NUMBER

EVEN_NUMBER:
    LEA DX, msgEven
    MOV AH, 9
    INT 21H
    JMP EXIT

ODD_NUMBER:
    LEA DX, msgOdd
    MOV AH, 9
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
