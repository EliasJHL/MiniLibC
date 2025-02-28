;;
;; strlen.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Mon Feb 10 22:08:59 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Fri Feb 27 10:27:10 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strlen

strlen:
    XOR RAX, RAX
.loop:
    CMP BYTE[RDI + RAX], 0
    JE  .end
    inc RAX
    JMP .loop
.end:
    RET
