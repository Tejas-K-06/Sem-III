
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.STACK 100H
.DATA
MAIN DB "TANUSHKA$"
SUBSTRING DB "ANU$"
ANS1 DB "FOUND$"
ANS2 DB "NOT FOUND$" 
.CODE
MOV AX,@DATA
MOV DS,AX
MOV ES,AX
LEA SI,MAIN 
NEXT:
LEA DI,SUBSTRING
PUSH SI
BACK:
MOV AL,[SI]
MOV AH,[DI]
CMP AH,'$'
JZ YES     
CMP AL,'$'
JZ NOFOUND
CMP AL,AH
JNZ NO
INC DI
INC SI
JMP BACK 
NO:
POP SI
INC SI
MOV BL,[SI]
CMP BL,'$'
JZ NOFOUND
JMP NEXT
NOFOUND:
LEA DX,ANS2
MOV AH,09H
INT 21H
JMP EXIT
YES:
LEA DX,ANS1
MOV AH,09H
INT 21H 
EXIT:   
MOV AH,4CH
INT 21H
END

ret




