
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

MOV SI,2000H
MOV CL,09H
LOOP1:
MOV CH,CL 
MOV BX,0000H
LOOP2:
MOV AL,[SI+BX]    
MOV AH,[SI+BX+01]
CMP AL,AH
JGE NEXT
MOV DL,[SI+BX+1]
MOV DH,[SI+BX]
MOV [SI+BX+01],DH
MOV [SI+BX],DL
NEXT:
INC BX
DEC CH
JNZ LOOP2
DEC CL
JNZ LOOP1
HLT

ret




