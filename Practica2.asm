.386
.model flat
option casemap:none

.code
; Funciones exportadas para que puedan ser llamadas desde C.
; Convencion cdecl de 32 bits: los argumentos se reciben en la pila
; y el llamador limpia la pila.

PUBLIC _SumarAsm
PUBLIC _MultiplicarAsm

_SumarAsm PROC
    mov eax, DWORD PTR [esp+4]    ; primer argumento
    add eax, DWORD PTR [esp+8]    ; segundo argumento
    ret
_SumarAsm ENDP

_MultiplicarAsm PROC
    mov eax, DWORD PTR [esp+4]    ; primer argumento
    imul eax, DWORD PTR [esp+8]   ; EAX = primer argumento * segundo
    ret
_MultiplicarAsm ENDP

END
