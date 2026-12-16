
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

MOV AX,000AH
CALL FACTORIAL
HLT
FACTORIAL:
CMP AX,1
JG FACT
MOV AX,1
RET
FACT:
PUSH AX
DEC AX
CALL FACTORIAL
POP BX
MUL BX
RET


ret




