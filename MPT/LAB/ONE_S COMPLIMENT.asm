
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

;ONE'S COMPLIMENT OF 8-BIT NO.
MOV AL,05H
NOT AL
HLT
 
;ONE'S COMPLIMENT OF 16-BIT NO.
MOV AX,5555H
NOT AX
HLT
ret




