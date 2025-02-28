;;
;; strcspn.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Wed Feb 12 18:07:04 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Fri Feb 27 10:27:14 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strcspn

strcspn:
    XOR AL, AL
    XOR BL, BL
    XOR R8, R8
    XOR R9, R9
.loop:
    CMP BYTE[RDI + R9], 0
    JE .exit
    MOV AL, BYTE[RDI + R9]
    JMP .check
    INC R9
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
    INC R9
    JMP .loop
.exit_list:
    MOV RAX, R9
    RET
.exit:
    XOR RAX, R9
    RET
