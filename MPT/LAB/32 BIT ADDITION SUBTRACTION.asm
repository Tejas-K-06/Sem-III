
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
;32 BIT ADDITION
MOV SI,2000H ;1ST NO. AT 2000H
MOV DI,3000H ;2ND NO. AT 3000H
MOV AX,[SI]
MOV BX,[DI]
ADD AX,BX
MOV [4000H],AX;RESULT IN 4000H
MOV AX,[SI+2]
MOV BX,[DI+2]
ADC AX,BX
MOV [4002H],AX
HLT


;32 BIT SUBTRACTION
MOV SI,2000H ;1ST NO. AT 2000H
MOV DI,3000H ;2ND NO. AT 3000H
MOV AX,[SI]
MOV BX,[DI]
SUB AX,BX
MOV [4000H],AX;RESULT IN 4000H
MOV AX,[SI+2]
MOV BX,[DI+2]
SBB AX,BX
MOV [4002H],AX
HLT
ret




