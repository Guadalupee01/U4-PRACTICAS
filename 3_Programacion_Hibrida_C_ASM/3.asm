.386
.model flat, stdcall
option casemap:none

.code
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
	mov eax, primero
	add eax, segundo
	ret
Sumar ENDP

END