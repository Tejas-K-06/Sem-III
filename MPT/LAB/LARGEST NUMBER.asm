
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H
.DATA
LARGE DB ?
.CODE
MOV AX,@DATA
MOV DS,AX
MOV SI,2000H
MOV CX,000AH
MOV AL,[SI] 
MOV LARGE,AL
INC SI
DEC CX
BACK:      
MOV AL,[SI]
CMP AL,LARGE
JLE NEXT
MOV LARGE,AL
NEXT:
INC SI
LOOP BACK
MOV AL,LARGE
HLT


ret




