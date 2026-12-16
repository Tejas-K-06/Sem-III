
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

;TO RUN SPECIFIC PROGRAM COMMENT OUT THE OTHERS
;8-BIT ADDITION
MOV AL,02H
MOV BL,03H
ADD AL,BL
HLT

;8-BIT SUBTRACTION
MOV AL,05H
MOV BL,03H
SUB AL,BL
HLT

;16-BIT ADDITION
MOV AX,1234H
MOV BX,4321H
ADD AX,BX
HLT 

;16-BIT SUBTRACTION
MOV AX,0005H
MOV BX,0003H
SUB AX,BX
HLT
ret




