
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H
.DATA
MAIN DB "HELLO MY NAME IS TANUSHKA.IS ISIS THISANK YOU IS$"
SUBSTRING DB "IS$" 
.CODE
MOV AX,@DATA
MOV DS,AX
MOV ES,AX
LEA SI,MAIN 
MOV CX,0000H
NEXT:
LEA DI,SUBSTRING 
PUSH SI
BACK:
MOV AL,[SI]
MOV AH,[DI]
CMP AH,'$'
JZ YES     
CMP AL,'$'
JZ ANS
CMP AL,AH
JNZ NEXT2
INC DI
INC SI
JMP BACK
NEXT2:
POP SI
INC SI
MOV BL,[SI]
CMP BL,'$'
JZ ANS
JMP NEXT 
YES:
INC CX 
JMP NEXT
ANS:
MOV AX,CX;COUNT IN AX
END


ret




