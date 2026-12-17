%include "asm_io.inc"
global main
section .data
section .text
main:
mov ecx,10
mov eax,1
 boucle:
  mul ecx
  dec ecx
  cmp ecx,1
  jge boucle
  call print_int
 ret
  section .note.GNU-stack noalloc noexec nowrite
 
   
