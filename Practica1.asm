.386
.model flat, stdcall
.stack 4096
INCLUDE Irvine32.inc

.data
    titulo      BYTE "PRACTICA 1 - POSICIONAMIENTO DEL CURSOR Y COLORES",0
    linea1      BYTE "Este texto aparece en la posicion (5, 5).",0
    linea2      BYTE "Este texto aparece en la posicion (10, 8).",0
    linea3      BYTE "El cursor se posiciona usando Gotoxy.",0
    despedida   BYTE "Fin de la practica.",0

.code
main PROC
    call Clrscr

    ; Titulo en amarillo sobre fondo azul.
    mov eax, 1Eh
    call SetTextColor
    mov dh, 1
    mov dl, 5
    call Gotoxy
    mov edx, OFFSET titulo
    call WriteString

    ; Primer mensaje en verde claro.
    mov eax, 0Ah
    call SetTextColor
    mov dh, 5
    mov dl, 5
    call Gotoxy
    mov edx, OFFSET linea1
    call WriteString

    ; Segundo mensaje en rojo claro.
    mov eax, 0Ch
    call SetTextColor
    mov dh, 8
    mov dl, 10
    call Gotoxy
    mov edx, OFFSET linea2
    call WriteString

    ; Tercer mensaje en cian.
    mov eax, 0Bh
    call SetTextColor
    mov dh, 11
    mov dl, 15
    call Gotoxy
    mov edx, OFFSET linea3
    call WriteString

    ; Restaurar los colores normales y mostrar el cierre.
    mov eax, 07h
    call SetTextColor
    mov dh, 15
    mov dl, 5
    call Gotoxy
    mov edx, OFFSET despedida
    call WriteString

    call Crlf
    call WaitMsg
    exit
main ENDP
END main
