%include "asm_io.inc"
section .data
    msg_enter db "Entrez un nombre: ", 0
    msg_sum   db "La somme est: ", 0

section .bss
    tableau  resd 10
    somme    resd 1
section .text
    global main
main:
    mov ecx, 0               ; compteur i
    mov dword [somme], 0     ; somme = 0
    mov esi, tableau         ; pointeur sur début du tableau

saisir:
    cmp ecx, 10
    jge fin_saisir
    mov eax, msg_enter
    call print_string
    
    call read_int            ; résultat dans eax

    mov [esi], eax           ; stocker dans tableau[i]
    add esi, 4               ; avancer pointeur

    add dword [somme], eax   ; somme += eax

    inc ecx
    jmp saisir

fin_saisir:
    mov eax, msg_sum
    call print_string

    mov eax, [somme]
    call print_int
    call print_nl
    ret

  section .note.GNU-stack noalloc noexec nowrite
