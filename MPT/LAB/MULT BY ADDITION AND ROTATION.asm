
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
MULTIPLICATION USING ADDITION
MOV AL,04H
MOV BL,04H
MOV CL,BL
DEC CL
BACK:
ADD AL,BL
DEC CL
JNZ BACK
HLT                           

;MULTIPLICATION USING ROTATION
MOV AL,04H
MOV BL,04H
MOV CL,08H 
XOR DX,DX
BACK:
TEST BL,01H
JZ NEXT
ADD DX,AX
NEXT:
ROL AL,01H
ROR BL,01H
DEC CL
JNZ BACK
MOV AX,DX
HLT

ret




