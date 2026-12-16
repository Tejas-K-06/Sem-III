org 100h

;Step 1: Initialize 2000H block with 01H to 0AH
    MOV SI, 2000H      ; Start address 2000H
    MOV CL, 0AH        ; 10 numbers
    MOV AL, 01H        ; First value

INITIALIZE_2000:
    MOV [SI], AL       ; Store AL at 2000H block
    INC AL             ; Next value
    INC SI
    DEC CL
    JNZ INITIALIZE_2000

;Step 2: Initialize 3000H block with 11H to 1AH
    MOV DI, 3000H      ; Start address 3000H
    MOV CL, 0AH        ; 10 numbers
    MOV AL, 11H        ; First value

INITIALIZE_3000:
    MOV [DI], AL       ; Store AL at 3000H block
    INC AL             ; Next value
    INC DI
    DEC CL
    JNZ INITIALIZE_3000

;Step 3: Block Exchange between 2000H and 3000H
    MOV SI, 2000H      ; Source block
    MOV DI, 3000H      ; Destination block
    MOV CX, 000AH      ; 10 bytes to swap

EXCHANGE_LOOP:
    MOV AL, [SI]       ; Get byte from 2000H
    MOV BL, [DI]       ; Get byte from 3000H
    MOV [SI], BL       ; Put 3000H’s data into 2000H
    MOV [DI], AL       ; Put 2000H’s data into 3000H

    INC SI             ; Next address in 2000H block
    INC DI             ; Next address in 3000H block
    DEC CX
    JNZ EXCHANGE_LOOP

ret