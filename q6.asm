; Affiche les 20 premiers éléments de Fibonacci

%include "asm_io.inc"

section .data

section .text
    global main

main:
    ; initialisation
    mov eax, 0        ; f0
    mov ebx, 1        ; f1
    mov ecx, 20       ; compteur

boucle:
    ; afficher eax
    push eax
    call print_int
    call print_nl
    pop eax

    ; calcul suivant
    add eax, ebx      ; f(n+2) = f(n) + f(n+1)
    xchg eax, ebx     ; échanger pour prochaine itération

    dec ecx
    jnz boucle

  ret
  section .note.GNU-stack noalloc noexec nowrite
