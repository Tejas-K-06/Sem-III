
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

MOV SI,2000H
MOV DI,2004H
MOV AX,2000H
MOV DX,2002H
MOV BX,2004H
DIV BX
MOV [2006H],DX
MOV [2008H],AX
HLT

ret




