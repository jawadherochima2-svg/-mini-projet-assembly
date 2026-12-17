; Affiche en décimal la valeur binaire 10110101 (181)

%include "asm_io.inc"

section .data

section .text
    global main
main:
    ; Charger la valeur binaire dans eax
    mov eax, 10110101b      ; nombre binaire = 181 en décimal

    ; Afficher le nombre en décimal
    call print_int          ; fonction de asm_io qui affiche eax en décimal

    ; Fin du programme
    ret
    section .note.GNU-stack noalloc noexec nowrite
