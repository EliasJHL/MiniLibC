;;
;; strrchr.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Tue Feb 11 17:48:13 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Wed Feb 11 19:33:22 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global my_strrchr


my_strrchr:
    XOR RAX, RAX
    XOR RCX, RCX
    XOR R8, R8
.loop:
    CMP BYTE[RDI], 0
    JE  .finish
    CMP BYTE [RDI], SIL
    JE  .found
    INC RDI
    JMP .loop
.found:
    MOV R8, RDI
    INC RDI
    JMP .loop
.finish:
    MOV RAX, R8
    RET