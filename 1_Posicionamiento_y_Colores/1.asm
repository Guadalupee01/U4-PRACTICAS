INCLUDE Irvine32.inc

.data
aviso BYTE "Presione una tecla para continuar", 0
msgInicio BYTE "ABCD", 0
reemplazo BYTE "XY", 0

.code
main PROC
	
mov eax, yellow + (0001b*16) 
call setTextColor
call Clrscr

mov edx, offset aviso
call WriteString
call readChar

mov dl, 20  
mov dh, 10  
call Gotoxy

mov edx, offset msgInicio
call WriteString
call Crlf

mov dl, 21
mov dh, 10
call Gotoxy
call readChar

mov eax, red + (black*16)
call setTextColor

mov edx, offset reemplazo
call WriteString
call Crlf

exit

main ENDP
END main