#include <stdio.h>

/* Funciones implementadas en ensamblador (Practica2.asm). */
extern int SumarAsm(int a, int b);
extern int MultiplicarAsm(int a, int b);

int main(void)
{
    int numero1 = 12;
    int numero2 = 5;
    int suma;
    int producto;

    suma = SumarAsm(numero1, numero2);
    producto = MultiplicarAsm(numero1, numero2);

    printf("PRACTICA 2 - PROGRAMACION HIBRIDA C Y ENSAMBLADOR\n\n");
    printf("Primer numero: %d\n", numero1);
    printf("Segundo numero: %d\n\n", numero2);
    printf("La suma calculada en ensamblador es: %d\n", suma);
    printf("La multiplicacion calculada en ensamblador es: %d\n", producto);

    return 0;
}
