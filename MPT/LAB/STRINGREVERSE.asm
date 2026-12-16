
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H
.DATA
MSG1 DB "TANUSHKA$"
MSG2 DB 20 DUP(?) 
.CODE
MOV AX,@DATA
MOV DS,AX
MOV ES,AX
LEA SI,MSG1
LEA DI,MSG2
MOV CL,00H 
LENGTH:     
MOV AL,[SI]
CMP AL,"$"
JZ NEXT
INC SI
INC CL
JMP LENGTH
NEXT:
MOV BL,CL;LENGTH OF THE STRING IS STORED IN 'BL' 
LEA SI,MSG1
ADD SI,CX
DEC SI
STD
BACK:
MOVSB
ADD DI,02H
DEC CL
JNZ BACK 
MOV BYTE PTR [DI],"$"
LEA DX,MSG2
MOV AH,09H
INT 21H
MOV AH,4CH 
INT 21H
END 


ret