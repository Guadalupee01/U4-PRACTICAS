INCLUDE Irvine32.inc

.data
titulo  BYTE "UNIDADES DISPONIBLES", 0
aviso   BYTE "Conecte o retire una USB y presione una tecla", 0
salir   BYTE "Presione ESC para terminar", 0
error   BYTE "NO SE PUDIERON CONSULTAR LAS UNIDADES", 0
unidad  BYTE "A:/  ", 0
mascara DWORD ?

.code
main PROC
Actualizar:
	call Clrscr

	mov edx, OFFSET titulo 
	call WriteString
	call Crlf

	INVOKE GetLogicalDrives

	cmp eax, 0
	je ErrorLectura

	mov mascara, eax
	mov unidad, "A"

Revisar:
	test mascara, 1
	jz Siguiente

	mov edx, OFFSET unidad
	call WriteString
	call Crlf

Siguiente:
	shr mascara, 1
	inc unidad  
	
	cmp unidad, "Z"
	jbe Revisar

	jmp Esperar

ErrorLectura:
	mov edx, OFFSET error
	call WriteString
	call Crlf

Esperar:
	mov edx, OFFSET aviso
	call WriteString
	call Crlf

	mov edx, OFFSET salir
	call WriteString
	call Crlf

	call ReadChar

	cmp al, 27
	jne Actualizar
	exit

main ENDP

END main