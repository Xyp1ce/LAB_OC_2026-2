section .text
    global _minimo
    global _maximo
    global _sumatoria

%macro PROTOENTRADA 0
    push ebp 
    mov ebp, esp
%endmacro

%macro PROTOSALIDA 0
    pop ebp
    ret
%endmacro

%macro WHILE 4
    ; %1 iterador
    ; %2 subrutina a llamar
    ; %3 Longitud
    ; %4 etiquetas unicas
    .%4_inicio:
        cmp %3, %1 ; longitud - posicion
        jle .%4_fin
        call %2
        inc %1
        jmp .%4_inicio
    .%4_fin:
%endmacro

_minimo:
    PROTOENTRADA
    push ebx
    push ecx
    push esi

    mov ebx, [ebp + 8] ; Direccion del arreglo
    mov eax, [ebx] ; EAX = Minimo = Primer valor del arreglo
    mov ecx, 0 ; Primer indice del arreglo
    mov edx, [ebp + 12] ; Longitud del arreglo 

    WHILE ecx, sub_minimo, edx, minimo

    .fin:
        pop esi
        pop ecx
        pop ebx
        PROTOSALIDA

sub_minimo:
    cmp [ebx+ecx*4], eax ; array[i] - minimo < minimo?
        jl .cambiar
        jmp .omitir
        .cambiar:
            mov esi, [ebx+ecx*4]
            xchg esi, eax
    .omitir:
    ret

_maximo:
    PROTOENTRADA
    push ebx
    push ecx
    push esi

    mov ebx, [ebp + 8] ; Direccion del arreglo
    mov eax, [ebx] ; EAX = Minimo = Primer valor del arreglo
    mov ecx, 0 ; Primer indice del arreglo
    mov edx, [ebp + 12] ; Longitud del arreglo 

    WHILE ecx, sub_maximo, edx, maximo

    .fin:
        pop esi
        pop ecx
        pop ebx
        PROTOSALIDA

sub_maximo:
    cmp eax, [ebx+ecx*4]; maximo - array[i] < 0?
        jl .cambiar
        jmp .omitir
        .cambiar:
            mov esi, [ebx+ecx*4]
            xchg esi, eax
    .omitir:
    ret

_sumatoria:
    PROTOENTRADA
    push ebx
    push ecx
    push esi

    mov ebx, [ebp + 8] ; Direccion del arreglo
    mov eax, 0 ; eax = sum = 0
    mov ecx, 0 ; Primer indice del arreglo
    mov edx, [ebp + 12] ; Longitud del arreglo 

    WHILE ecx, sub_sumatoria, edx, sumatoria

    .fin:
        pop esi
        pop ecx
        pop ebx
        PROTOSALIDA

sub_sumatoria:
    add eax, [ebx+ecx*4]; sum (eax) + array[i]
    ret