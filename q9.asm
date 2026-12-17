%include "asm_io.inc"

section .data
    message db "Entrez n : ",0
    resultat db "Somme = ",0

section .text
    global main

somme:
    mov ebx, eax        ; ebx = n
    inc eax             ; eax = n+1
    imul eax, ebx       ; eax = n*(n+1)

    ; Division par 2 avec div
    mov ebx, 2          ; diviseur = 2
    xor edx, edx        ; edx doit être 0 avant div
    div ebx             ; eax = eax / 2

    ret

main:
    ; Demander à l'utilisateur de saisir n
    mov eax, message
    call print_string
    call read_int       ; lire entier dans eax

    ; Appeler la fonction somme(n)
    call somme

    ; Afficher le résultat
    mov ebx, eax        ; sauvegarder résultat
    mov eax, resultat
    call print_string
    mov eax, ebx
    call print_int
    call print_nl

    ; Quitter
    ret
    section .note.GNU-stack noalloc noexec nowrite

