#include <stdio.h>
#include <stdlib.h>
#include <time.h>

extern void set_bit(unsigned char *value, unsigned char bit);
extern unsigned char get_bit(unsigned char value, unsigned char bit);
void update_temp(int *temps);
void update_flags(int *temps,int *last_temps, unsigned char *flags);

int main() {
    srand(time(NULL));

    unsigned char flags[2] = {0};
    // Temperaturas inicializadas en 25 grados
    int ultimas_lecturas[2] = {25, 25}; 
    int temp_sensores[2] = {25, 25};

    int opc = 1;
    do {
        update_flags(temp_sensores, ultimas_lecturas, flags);
        printf("\n[1] Actualizar");
        printf("\n[2] Salir");
        printf("\n\nSelecciona una opción>> ");
        scanf("%d", &opc);
        if (opc == 1)
            update_temp(temp_sensores);
    } while (opc != 2); 
    return 0;
}

void update_temp(int *temps) {
    int min = -5;
    int max = 5;
    int temp = min + rand() % (max - min + 1);
    temps[0]+=temp;
    temp = min + rand() % (max - min + 1);
    temps[1]+=temp;
}

void update_flags(int *temps,int *last_temps, unsigned char *flags) {

    /*
    bit: 7 6 5 4 3 2 1 0
    flag:    U D G T O N
    U: La temperatura subió.
    D: La temperatura bajó.
    G: Diferencia mayor a 2 grados.
    T: Diferencia de 2 grados.
    O: Diferencia de 1 grado.
    N: No cambio.
    */

    for(int i = 0; i < 2; i++) {
        flags[i] = 0;

        // Revisar diferencias
        int diff_sen = abs(last_temps[i] - temps[i]);

        unsigned char bit = 0;

        if (temps[i] < last_temps[i]) {
            bit = 4;
            set_bit(&flags[i], bit); // Activar flag D
        } else if (temps[i] > last_temps[i]) {
            bit = 5;
            set_bit(&flags[i], bit); // Activar flag U
        }   

        if(diff_sen == 0) {
            bit = 0;
            set_bit(&flags[i], bit); // Flag N no cambio
        } else if (diff_sen == 1) {
            bit = 1;
            set_bit(&flags[i], bit); // Flag I diferencia de 1 grado
        } else if (diff_sen == 2) {
            bit = 2;
            set_bit(&flags[i], bit); // Flag T diferencia de 2 grados
        } else if (diff_sen > 2) { 
            bit = 3;
            set_bit(&flags[i], bit); // Flag G diferencia de mayor de 3 grados
        }

        /*
        - (guión): no cambió.
        <: Bajó 1 grado.
        <<: Bajó 2 grados.
        <<<: Bajó 3 o más grados
        >: Subió 1 grado.
        >>: Subió 2 grados.
        >>>: Subió 3 o más grados.
        */
        
        printf("\nSENSOR %d: ~%d°C", i + 1, temps[i]);

        bit = 5;
        unsigned char bit_up = get_bit(flags[i], bit);
        bit = 4;
        unsigned char bit_down = get_bit(flags[i], bit);

        bit = 0;
        unsigned char bit_estado = get_bit(flags[i], bit);
        if (bit_estado) {
            printf(" -");
        } else if(bit_up) {
            bit = 1;
            bit_estado = get_bit(flags[i], bit);
            if(bit_estado) {
                printf(" >");
            } else {
                bit = 2;
                bit_estado = get_bit(flags[i], bit);
                if(bit_estado) {
                    printf(" >>");
                } else {
                    bit = 3;
                    bit_estado = get_bit(flags[i], bit);
                    if(bit_estado) {
                        printf(" >>>");
                    }
                }
            }
        } else if(bit_down) {
            bit = 1;
            bit_estado = get_bit(flags[i], bit);
            if(bit_estado) {
                printf(" <");
            } else {
                bit = 2;
                bit_estado = get_bit(flags[i], bit);
                if(bit_estado) {
                    printf(" <<");
                } else {
                    bit = 3;
                    bit_estado = get_bit(flags[i], bit);
                    if(bit_estado) {
                        printf(" <<<");
                    }
                }
            }
        }

        last_temps[i] = temps[i];
    }
}