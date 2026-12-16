
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
MOV SI,2000H
MOV DI,2001H
MOV AL,[SI]
MOV BL,[DI]
MUL BL
MOV [2002H],AL
HLT

ret




