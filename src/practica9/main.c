#include <stdio.h>
extern int _maximo(int*, int); 
extern int _minimo(int*, int);
extern int _sumatoria(int*, int);

int main() {
    // Inicializar cadena
    int array[5] = {5, -1, 9, 14, -6};
    int len = sizeof(array)/sizeof(int);
    for (int i = 0; i < len; i++) {
        printf("%d ", array[i]);
    }
    printf("\nMinimo: %d\n", _minimo(array, len));
    printf("\nMáximo: %d\n", _maximo(array, len));
    printf("\nSumatoria: %d\n", _sumatoria(array, len));
    return 0; 
}