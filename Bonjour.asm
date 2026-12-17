                                     global main
                                     section .data
                                     msg:
                                     db "Bonne journee",0
                                     section .text
                                     main:
                                     mov eax,4
                                     mov ecx,msg
                                     mov edx,13
                                     mov ebx,1
                                     int 0x80

                                     mov eax,1
                                     mov ebx,0
                                     int 0x80
