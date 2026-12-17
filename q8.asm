%include "asm_io.inc"

section .text
    global main
    
main:
    ; Empiler directement sur la pile du processeur
    push dword 7
    push dword 2
    push dword 3

    ; Dépiler et afficher
    pop eax           ;eax = 3
    call print_int
    call print_nl

    pop eax           ;eax = 2
    call print_int
    call print_nl

    pop eax           ;eax = 7
    call print_int
    call print_nl

  ret
  section .note.GNU-stack noalloc noexec nowrite
