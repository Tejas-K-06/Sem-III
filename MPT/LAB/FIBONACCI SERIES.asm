
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

MOV SI,2000H
MOV CX,000FH ;LET N=15
MOV AX,0000H
MOV BX,0001H 
BACK:
ADD AX,BX
MOV [SI],AX
MOV BX,[SI-2]
INC SI
INC SI
LOOP BACK
HLT

ret




