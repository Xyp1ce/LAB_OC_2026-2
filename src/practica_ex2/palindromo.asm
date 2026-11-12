%include "../../lib/pc_io.inc"  

section .data
    msg db "", 0
section .bss

section .text
    global _start

_start:
    mov ebx, msg
    call _palindromo
    call putchar
    mov al, 0x0A
    call putchar

    mov eax, 1
    xor ebx, ebx
    int 0x80

_palindromo:
    push esi 
    push edi

    xor eax, eax

    ; asignar el inicio de la cadena a esi 
    mov esi, ebx

    push ebx
    ; buscar el último carácter
    .buscar_nulo:
        cmp byte [ebx], 0
        je .fin_cadena
        inc ebx
        jmp .buscar_nulo
    .fin_cadena:
        dec ebx
        mov edi, ebx
        pop ebx ; recuperar la dirección de inicio de cadena
    
    .verificar_palindromo:
        cmp esi, edi ; si la direccion de esi paso a la de edi entonces la palabra es palindroma
        jae .es_palindromo
        cmp byte [esi], 0x20
        jne .verificar_edi_espacio
        inc esi
        .verificar_edi_espacio:
            cmp byte [edi], 0x20
            jne .comparar_punteros
            dec edi
        .comparar_punteros:
            mov al, byte [edi]
            cmp byte [esi], al
            jne .no_es_palindromo
            inc esi
            dec edi
            jmp .verificar_palindromo
    
    .no_es_palindromo:
        mov al, '0'
        jmp .fin
    .es_palindromo:
        mov al, '1'
    .fin:
        pop edi
        pop esi
        ret
