%include "../../lib/pc_io.inc"

section .text
    global set_bit
    global get_bit
    global _start

set_bit:
    push ebp
    mov ebp, esp

    push eax
    push ecx
    push edx

    mov eax, [ebp+8] ; Valor a modificar
    movzx ecx, byte [ebp+12] ; Posicion del bit
    mov edx, 1 ; Registro para generar la mascara
    shl edx, cl ; rotar a la izquierda n bits
    or byte [eax], dl ; aplicar mascara

    pop edx
    pop ecx
    pop eax

    pop ebp
    ret

get_bit:
    push ebp
    mov ebp, esp

    push edx
    push ecx

    xor eax, eax

    mov edx, [ebp+8] ; valor
    movzx ecx, byte [ebp+12] ; posicion del bit
    inc ecx

    shr edx, cl ; el bit quedará en la Carry Flag
    lahf ; guardar las banderas en AH
    and ah, 1; Desactivar el resto de bandera, conservar unicamente CF
    shr eax, 8

    pop ecx
    pop edx

    pop ebp
    ret