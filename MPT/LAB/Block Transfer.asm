
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
MOV SI, 2000H       ; Start address 2000H
MOV CL, 0AH         ; Total 10 numbers (01H to 0AH)
MOV AL, 01H         ; First value = 01H

STORE_LOOP:
    MOV [SI], AL        ; Store AL at [SI]
    INC AL              ; Next value
    INC SI              ; Next memory location
    DEC CL              ; One less to go
JNZ STORE_LOOP      ; Repeat until CL = 0

    
MOV SI, 2000H       ; Source start
MOV DI, 3000H       ; Destination start
MOV CX, 000AH       ; 10 bytes to copy

COPY_LOOP:
    MOV AL, [SI]        ; Read from source
    MOV [DI], AL        ; Write to destination
    INC SI              ; Next source
    INC DI              ; Next destination
    DEC CX
JNZ COPY_LOOP       ; Continue until CX=0
ret




