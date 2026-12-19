; Find the smallest of three numbers

.MODEL SMALL
.STACK 100H
.DATA
    num1 DB 18
    num2 DB 7
    num3 DB 21
    msgNum1 DB 'Num1 is the smallest$'
    msgNum2 DB 'Num2 is the smallest$'
    msgNum3 DB 'Num3 is the smallest$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, num1
    MOV BL, num2
    CMP AL, BL
    JLE CHECK_NUM1_NUM3

    MOV AL, num2

CHECK_NUM1_NUM3:
    MOV BL, num3
    CMP AL, BL
    JLE CHECK_FIRST_NUMBER

NUM3_SMALLEST:
    LEA DX, msgNum3
    MOV AH, 9
    INT 21H
    JMP EXIT

CHECK_FIRST_NUMBER:
    CMP AL, num1
    JE NUM1_SMALLEST

NUM2_SMALLEST:
    LEA DX, msgNum2
    MOV AH, 9
    INT 21H
    JMP EXIT

NUM1_SMALLEST:
    LEA DX, msgNum1
    MOV AH, 9
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
