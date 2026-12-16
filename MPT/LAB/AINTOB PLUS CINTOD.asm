
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H
.DATA
A DB 02H
B DB 05H
C DB 03H
D DB 07H
.CODE
MOV AX,@DATA
MOV DS,AX 
MOV AL,A
MUL B 
MOV BX,AX
MOV AL,C
MUL D
ADD AX,BX
HLT

ret




