
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

;MASKING 8BITS LSB OF 16 BIT NO.
MOV AX,0FFFFH
AND AX,00FFH
;HLT
 
;MASKING 8BITS MSB OF 16 BIT NO.
MOV AX,0FFFFH
AND AX,0FF00H
HLT
ret




