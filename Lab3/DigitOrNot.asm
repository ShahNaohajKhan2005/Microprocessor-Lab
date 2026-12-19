; Check whether a character is a digit

.MODEL SMALL
.STACK 100H
.DATA
    ch DB '7'
    msgDigit DB 'Digit$'
    msgNotDigit DB 'Not a digit$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AL, ch
    CMP AL, '0'
    JB NOT_DIGIT
    CMP AL, '9'
    JA NOT_DIGIT

DIGIT:
    LEA DX, msgDigit
    MOV AH, 9
    INT 21H
    JMP EXIT

NOT_DIGIT:
    LEA DX, msgNotDigit
    MOV AH, 9
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
