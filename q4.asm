%include "asm_io.inc"
global main
section .data
       msg db "10"
section .text
main:
      mov eax,0         ;initialisation de EAX par 0
   boucle:
     call print_int     ;afficher la valeur chargee dans EAX
     call print_nl      ;retour a la ligne apres l'ecriture de chaque nombre
     inc eax            ;incrementation de EAX
     cmp eax,50         ;comparaison de contenu de EAX et la valeur 50
     jbe boucle         ;sauter vers boucle si EAX <= 50
     ret                ;exit
section .note.GNU-stack noalloc noexec nowrite
