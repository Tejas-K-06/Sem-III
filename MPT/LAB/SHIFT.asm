
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

;SHIFT LEFT OF 8 BIT NO.
MOV AL,08H
SHL AL,01H
HLT
 
;SHIFT RIGHT OF 8 BIT NO.
MOV AL,08H
SHR AL,01H
HLT 

;SHIFT LEFT OF 16 BIT NO.
MOV AX,0108H
SHL AX,01H
HLT 

;SHIFT RIGHT OF 16 BIT NO.
MOV AX,0101H
SHR AX,01H
HLT
ret




