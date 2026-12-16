
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

MOV CH,02H
MOV CL,04H
MOV BL,00H
BACK:
SHL BL,CL
MOV AH,01H
INT 21H
CMP AL,41H
JC L1
SUB AL,07H
L1:
SUB AL,30H
ADD BL,AL
DEC CH
JNZ BACK

MOV CH,02H
MOV CL,04H
BACK2:
ROL BL,CL
MOV DL,BL
AND DL,0FH
CMP DL,0AH
JC L2
ADD DL,07H
L2:
ADD DL,30H
MOV AH,02H
INT 21H
DEC CH
JNZ BACK2
HLT

ret




