
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H
.DATA
STRING1 DB "TANUSHKA$" 
STRING2 DB 20 DUP(?)
.CODE
MOV AX,@DATA
MOV DS,AX
MOV ES,AX
MOV SI,OFFSET STRING1
MOV DI,OFFSET STRING2
CLD
REP MOVSB
LEA DX,STRING2
MOV AH,09H
INT 21H
MOV AH,4CH
INT 21H
END

ret




