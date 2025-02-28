;;
;; memmove.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Wed Feb 12 19:46:38 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Sat Feb 28 10:38:37 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global memmove

memmove:
    XOR AL, AL
    XOR R8, R8
.loop:
    CMP RDX, 0
    JE .exit

    MOV AL, BYTE[RSI + R8]
    MOV BYTE[RDI + R8], AL

    INC R8
    DEC RDX
    JMP .loop
.exit:
    MOV RAX, RDI
    RET
    