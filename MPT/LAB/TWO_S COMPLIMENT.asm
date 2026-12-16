
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

;TOW'S COMPLIMENT OF 8-BIT NO.
MOV AL,02H
NEG AL
HLT

;TOW'S COMPLIMENT OF 16-BIT NO.
MOV AX,0505H
NEG AX
HLT

ret




