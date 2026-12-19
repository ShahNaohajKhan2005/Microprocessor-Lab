; Find the largest of three numbers

.MODEL SMALL
.STACK 100H
.DATA
    num1 DB 18
    num2 DB 25
    num3 DB 21
    msgNum1 DB 'Num1 is the largest$'
    msgNum2 DB 'Num2 is the largest$'
    msgNum3 DB 'Num3 is the largest$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, num1
    MOV BL, num2
    CMP AL, BL
    JGE CHECK_NUM1_NUM3

    MOV AL, num2

CHECK_NUM1_NUM3:
    MOV BL, num3
    CMP AL, BL
    JGE CHECK_FIRST_NUMBER

NUM3_LARGEST:
    LEA DX, msgNum3
    MOV AH, 9
    INT 21H
    JMP EXIT

CHECK_FIRST_NUMBER:
    CMP AL, num1
    JE NUM1_LARGEST

NUM2_LARGEST:
    LEA DX, msgNum2
    MOV AH, 9
    INT 21H
    JMP EXIT

NUM1_LARGEST:
    LEA DX, msgNum1
    MOV AH, 9
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
