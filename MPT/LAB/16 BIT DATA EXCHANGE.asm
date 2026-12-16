
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

MOV SI,2000H
MOV DI,3000H
MOV CX,0005H
BACK:
MOV AX,[SI]
MOV BX,[DI]
MOV [SI],BX
MOV [DI],AX
INC SI
INC SI
INC DI
INC DI
LOOP BACK
HLT

ret




