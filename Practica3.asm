.386
.model flat, stdcall
.stack 4096
INCLUDE Irvine32.inc

; GetLogicalDrives pertenece a Kernel32.dll.
; Devuelve en EAX una mascara de bits: bit 0 = unidad A:, bit 1 = B:, etc.
GetLogicalDrives PROTO STDCALL

.data
    titulo       BYTE "PRACTICA 3 - CONSULTA Y DETECCION DE UNIDADES",0
    actuales     BYTE "Unidades disponibles al iniciar: ",0
    esperando    BYTE 13,10,"Monitoreando unidades. Conecte una memoria USB para probar.",0
    nueva        BYTE 13,10,"Nueva unidad detectada: ",0
    espacio      BYTE " ",0

    mascaraAnterior DWORD 0
    mascaraActual   DWORD 0
    mascaraNuevas   DWORD 0

.code
main PROC
    call Clrscr
    mov edx, OFFSET titulo
    call WriteString
    call Crlf

    ; Consultar las unidades que existen al iniciar.
    INVOKE GetLogicalDrives
    mov mascaraAnterior, eax

    mov edx, OFFSET actuales
    call WriteString

    mov esi, eax
    mov ecx, 26
    mov bl, 'A'

MostrarIniciales:
    test esi, 1
    jz SiguienteInicial

    mov al, bl
    call WriteChar
    mov al, ':'
    call WriteChar
    mov al, '\'
    call WriteChar
    mov edx, OFFSET espacio
    call WriteString

SiguienteInicial:
    shr esi, 1
    inc bl
    loop MostrarIniciales

    mov edx, OFFSET esperando
    call WriteString
    call Crlf

; Consultar repetidamente el estado de las unidades.
Monitorear:
    mov eax, 2000
    call Delay

    INVOKE GetLogicalDrives
    mov mascaraActual, eax

    ; Bits nuevos = mascaraActual AND NOT mascaraAnterior.
    mov eax, mascaraAnterior
    not eax
    and eax, mascaraActual
    mov mascaraNuevas, eax

    cmp eax, 0
    je ActualizarMascara

    mov esi, eax
    mov ecx, 26
    mov bl, 'A'

RevisarNuevas:
    test esi, 1
    jz SiguienteNueva

    mov edx, OFFSET nueva
    call WriteString
    mov al, bl
    call WriteChar
    mov al, ':'
    call WriteChar
    mov al, '\'
    call WriteChar
    call Crlf

SiguienteNueva:
    shr esi, 1
    inc bl
    loop RevisarNuevas

ActualizarMascara:
    mov eax, mascaraActual
    mov mascaraAnterior, eax
    jmp Monitorear

main ENDP
END main
