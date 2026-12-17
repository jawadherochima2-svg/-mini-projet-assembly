                         ; Bonne journee asm_io,

                         %include "asm_io.inc"
                         global main

                         section .data
                             msg db "Bonne journee", 0   ; chaîne terminée par zéro

                         section .text
                         main:
                             ; Appeler la fonction print_string de asm_io
                            mov eax, msg
                            call print_string
    
                            xor ebx,ebx
                            mov eax,1
                            ret
                            section .note.GNU-stack noalloc noexec nowrite
