
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H
.DATA
STRING DB "TAnuSHkA$"
.CODE
MOV AX,@DATA
MOV DS,AX
LEA SI,STRING
MOV CX,0000H
LENGTH:     
MOV AL,[SI]
CMP AL,"$"
JZ NEXT
INC SI
INC CX
JMP LENGTH
NEXT:
MOV BX,CX
LEA SI,STRING
BACK:
MOV AL,[SI]
CMP AL,'A'
JL SKIP
CMP AL,'Z'
JG CHECKLOWER
ADD AL,20H
JMP SKIP
CHECKLOWER:
CMP AL,'a'
JL SKIP
CMP AL,'z'
JG SKIP
SUB AL,20H
SKIP:
MOV [SI],AL
INC SI
LOOP BACK
LEA DX,STRING
MOV AH,09H
INT 21H
MOV AH,4CH
INT 21H
END
ret




