;;
;; strchr.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Tue Feb 11 12:40:38 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Sat Feb 28 18:12:10 2025 Elias Josué HAJJAR LLAUQUEN
;;
;; 1 rdi - 2 rsi - 3 rdx - 4rcx - 5 r8 - 6 r9

section .text
global strchr

;; charactères avec \ ne passent pas.

strchr:
    XOR RAX, RAX
.loop:
    CMP BYTE[RDI], 0
    JE  .notfound
    CMP BYTE [RDI], SIL
    JE  .found
    INC RDI
    JMP .loop
.found:
    MOV RAX, RDI
    RET
.notfound:
    XOR RAX, RAX
    RET ;return NULL
