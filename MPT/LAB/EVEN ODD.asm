
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
.MODEL SMALL
.STACK 100H
.DATA
MSG1 DB "EVEN$"
MSG2 DB "ODD$"
.CODE
MOV AX,@DATA
MOV DS,AX
MOV AX,00FFH
CLC
SHR AX,01H
JNC NEXT
LEA DX,MSG2
MOV AH,09H
INT 21H
JMP EXIT
NEXT:
LEA DX,MSG1
MOV AH,09H
INT 21H
JMP EXIT
EXIT:
MOV AH,4CH
INT 21H
END
ret




