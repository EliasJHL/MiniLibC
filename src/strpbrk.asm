;;
;; strpbrk.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Wed Feb 12 17:52:35 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Sat Feb 28 18:18:52 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strpbrk

strpbrk:
    XOR AL, AL
    XOR BL, BL
    XOR R8, R8
.loop:
    CMP BYTE[RDI], 0
    JE .exit
    MOV AL, BYTE[RDI]
    JMP .check
    INC RDI
    JMP .loop
.check:
    CMP BYTE[RSI + R8], 0
    JE .return_loop
    MOV BL, BYTE[RSI + R8]
    CMP AL, BL
    JE .exit_list
    INC R8
    JMP .check
.return_loop:
    XOR R8, R8
    INC RDI
    JMP .loop
.exit_list:
    MOV RAX, RDI
    RET
.exit:
    XOR RAX, RAX
    RET
