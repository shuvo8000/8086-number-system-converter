.MODEL SMALL
.STACK 100H

.DATA

; =========================
; MAIN MENU
; =========================

MENU DB 13,10,' NUMBER SYSTEM CONVERSION !!!',13,10
     DB '1. Decimal to Binary',13,10
     DB '2. Decimal to Hexadecimal',13,10
     DB '3. Binary to Decimal',13,10
     DB '4. Hexadecimal to Decimal',13,10
     DB '5. Exit',13,10
     DB 'Choose Option: $'

; =========================
; INPUT MESSAGES
; =========================

MSG_DEC DB 13,10,'Enter Decimal Number (0-255): $'
MSG_BIN DB 13,10,'Enter Binary Number (maximum 8 bits): $'
MSG_HEX DB 13,10,'Enter Hex Number (2 digits): $'

; =========================
; OTHER MESSAGES
; =========================

RESULT DB 13,10,'Result = $'
INVALID DB 13,10,'Invalid Input! Try Again.$'
NEWLINE DB 13,10,'$'

; =========================
; VARIABLES
; =========================

NUM DB ?

.CODE

MAIN PROC

    MOV AX,@DATA
    MOV DS,AX

; =========================
; MENU LOOP
; =========================

MENU_LOOP:

    LEA DX,MENU
    MOV AH,09H
    INT 21H

    ; Read menu choice
    MOV AH,01H
    INT 21H

    CMP AL,'1'
    JE DEC_TO_BIN

    CMP AL,'2'
    JE DEC_TO_HEX

    CMP AL,'3'
    JE BIN_TO_DEC

    CMP AL,'4'
    JE HEX_TO_DEC

    CMP AL,'5'
    JE EXIT_PROGRAM

    ; Invalid option
    LEA DX,INVALID
    MOV AH,09H
    INT 21H

    JMP MENU_LOOP


; =========================
; DECIMAL TO BINARY
; =========================

DEC_TO_BIN:

    CALL READ_DECIMAL

    LEA DX,RESULT
    MOV AH,09H
    INT 21H

    MOV AL,NUM

    CALL DECIMAL_TO_BINARY

    JMP MENU_LOOP


; =========================
; DECIMAL TO HEXADECIMAL
; =========================

DEC_TO_HEX:

    CALL READ_DECIMAL

    LEA DX,RESULT
    MOV AH,09H
    INT 21H

    MOV AL,NUM

    CALL DECIMAL_TO_HEX

    JMP MENU_LOOP


; =========================
; BINARY TO DECIMAL
; =========================

BIN_TO_DEC:

    CALL READ_BINARY

    JMP MENU_LOOP


; =========================
; HEXADECIMAL TO DECIMAL
; =========================

HEX_TO_DEC:

    CALL READ_HEX

    JMP MENU_LOOP


; =========================
; EXIT
; =========================

EXIT_PROGRAM:

    MOV AH,4CH
    INT 21H

MAIN ENDP


; =====================================================
; READ DECIMAL NUMBER
; Input: 0-255
; Output: NUM
; =====================================================

READ_DECIMAL PROC

    LEA DX,MSG_DEC
    MOV AH,09H
    INT 21H

    XOR BX,BX              ; BX = 0

READ_DEC:

    MOV AH,01H
    INT 21H

    ; Enter?
    CMP AL,13
    JE DECIMAL_DONE

    ; Check 0-9
    CMP AL,'0'
    JB DECIMAL_INVALID

    CMP AL,'9'
    JA DECIMAL_INVALID

    ; ASCII -> number
    SUB AL,'0'

    MOV AH,0

    ; Save digit
    MOV CX,AX

    ; BX = BX * 10
    MOV AX,BX
    MOV DX,10
    MUL DX

    ; Add digit
    ADD AX,CX

    ; Check >255
    CMP AX,255
    JA DECIMAL_INVALID

    MOV BX,AX

    JMP READ_DEC


DECIMAL_INVALID:

    LEA DX,INVALID
    MOV AH,09H
    INT 21H

    ; Clear input until Enter
CLEAR_DECIMAL:

    MOV AH,01H
    INT 21H

    CMP AL,13
    JNE CLEAR_DECIMAL

    JMP READ_DEC


DECIMAL_DONE:

    MOV NUM,BL

    RET

READ_DECIMAL ENDP


; =====================================================
; DECIMAL TO BINARY
; Input: AL = decimal number
; =====================================================

DECIMAL_TO_BINARY PROC

    ; Special case: 0
    CMP AL,0
    JNE BINARY_START

    MOV DL,'0'
    MOV AH,02H
    INT 21H

    JMP BINARY_DONE


BINARY_START:

    XOR CX,CX

    ; AX = number
    MOV AH,0


BINARY_LOOP:

    MOV BL,2

    ; AX / 2
    DIV BL

    ; AL = quotient
    ; AH = remainder

    PUSH AX

    INC CX

    ; Is quotient 0?
    CMP AL,0
    JNE BINARY_LOOP


PRINT_BINARY:

    POP AX

    ; Remainder = AH
    MOV DL,AH

    ADD DL,'0'

    MOV AH,02H
    INT 21H

    LOOP PRINT_BINARY


BINARY_DONE:

    LEA DX,NEWLINE
    MOV AH,09H
    INT 21H

    RET

DECIMAL_TO_BINARY ENDP


; =====================================================
; DECIMAL TO HEXADECIMAL
; Input: AL = decimal number
; =====================================================

DECIMAL_TO_HEX PROC

    ; Special case: 0
    CMP AL,0
    JNE HEX_START

    MOV DL,'0'
    MOV AH,02H
    INT 21H

    JMP HEX_DONE


HEX_START:

    XOR CX,CX

    MOV AH,0


HEX_LOOP:

    MOV BL,16

    ; AX / 16
    DIV BL

    ; AL = quotient
    ; AH = remainder

    PUSH AX

    INC CX

    CMP AL,0
    JNE HEX_LOOP


PRINT_HEX:

    POP AX

    MOV DL,AH

    ; 0-9?
    CMP DL,9
    JBE HEX_NUMBER

    ; A-F
    ADD DL,7

HEX_NUMBER:

    ADD DL,'0'

    MOV AH,02H
    INT 21H

    LOOP PRINT_HEX


HEX_DONE:

    LEA DX,NEWLINE
    MOV AH,09H
    INT 21H

    RET

DECIMAL_TO_HEX ENDP


; =====================================================
; BINARY TO DECIMAL
; =====================================================

READ_BINARY PROC

    LEA DX,MSG_BIN
    MOV AH,09H
    INT 21H

    XOR BX,BX              ; result = 0
    XOR CX,CX              ; bit counter


NEXT_BIT:

    MOV AH,01H
    INT 21H

    ; Enter?
    CMP AL,13
    JE BINARY_INPUT_DONE

    ; Check 0 or 1
    CMP AL,'0'
    JE VALID_BIT

    CMP AL,'1'
    JE VALID_BIT

    ; Invalid
    LEA DX,INVALID
    MOV AH,09H
    INT 21H

CLEAR_BINARY:

    MOV AH,01H
    INT 21H

    CMP AL,13
    JNE CLEAR_BINARY

    JMP READ_BINARY


VALID_BIT:

    ; Maximum 8 bits
    CMP CX,8
    JAE BINARY_TOO_LONG

    ; result = result * 2
    SHL BX,1

    ; If input = 1
    CMP AL,'1'
    JNE ZERO_BIT

    INC BX

ZERO_BIT:

    INC CX

    JMP NEXT_BIT


BINARY_TOO_LONG:

    LEA DX,INVALID
    MOV AH,09H
    INT 21H

CLEAR_BINARY2:

    MOV AH,01H
    INT 21H

    CMP AL,13
    JNE CLEAR_BINARY2

    JMP READ_BINARY


BINARY_INPUT_DONE:

    ; Empty input is invalid
    CMP CX,0
    JE READ_BINARY

    LEA DX,RESULT
    MOV AH,09H
    INT 21H

    MOV AX,BX

    CALL PRINT_DECIMAL

    RET

READ_BINARY ENDP


; =====================================================
; HEXADECIMAL TO DECIMAL
; Input: exactly 2 hexadecimal digits
; =====================================================

READ_HEX PROC

    LEA DX,MSG_HEX
    MOV AH,09H
    INT 21H

    XOR BX,BX

    MOV CX,2


HEX_INPUT:

    MOV AH,01H
    INT 21H

    ; Check 0-9
    CMP AL,'0'
    JB CHECK_LOWER

    CMP AL,'9'
    JBE HEX_NUMERIC


CHECK_LOWER:

    ; Check A-F
    CMP AL,'A'
    JB CHECK_SMALL

    CMP AL,'F'
    JBE HEX_UPPER


CHECK_SMALL:

    ; Check a-f
    CMP AL,'a'
    JB HEX_INVALID

    CMP AL,'f'
    JA HEX_INVALID

    ; Convert lowercase to uppercase
    SUB AL,20H


HEX_UPPER:

    ; A-F -> 10-15
    SUB AL,'A'
    ADD AL,10

    JMP ADD_HEX


HEX_NUMERIC:

    ; 0-9
    SUB AL,'0'


ADD_HEX:

    ; BX = BX * 16
    SHL BX,4

    ; Add digit
    XOR AH,AH
    ADD BX,AX

    LOOP HEX_INPUT

    ; Make sure Enter is pressed after 2 digits
    MOV AH,01H
    INT 21H

    CMP AL,13
    JE HEX_VALID

    ; Extra characters
    LEA DX,INVALID
    MOV AH,09H
    INT 21H

CLEAR_HEX:

    MOV AH,01H
    INT 21H

    CMP AL,13
    JNE CLEAR_HEX

    JMP READ_HEX


HEX_INVALID:

    LEA DX,INVALID
    MOV AH,09H
    INT 21H

CLEAR_HEX2:

    MOV AH,01H
    INT 21H

    CMP AL,13
    JE READ_HEX

    JMP CLEAR_HEX2


HEX_VALID:

    LEA DX,RESULT
    MOV AH,09H
    INT 21H

    MOV AX,BX

    CALL PRINT_DECIMAL

    RET

READ_HEX ENDP


; =====================================================
; PRINT DECIMAL NUMBER
; Input: AX = number
; =====================================================

PRINT_DECIMAL PROC

    ; Special case: 0
    CMP AX,0
    JNE PRINT_DEC_START

    MOV DL,'0'
    MOV AH,02H
    INT 21H

    JMP PRINT_DEC_DONE


PRINT_DEC_START:

    XOR CX,CX

DIVIDE_LOOP:

    XOR DX,DX

    MOV BX,10

    DIV BX

    ; Remainder in DX
    PUSH DX

    INC CX

    CMP AX,0
    JNE DIVIDE_LOOP


PRINT_LOOP:

    POP DX

    ADD DL,'0'

    MOV AH,02H
    INT 21H

    LOOP PRINT_LOOP


PRINT_DEC_DONE:

    LEA DX,NEWLINE
    MOV AH,09H
    INT 21H

    RET

PRINT_DECIMAL ENDP


END MAIN