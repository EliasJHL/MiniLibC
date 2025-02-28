;;
;; strstr.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Tue Feb 11 20:45:06 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Sat Feb 28 18:12:03 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strstr

strstr:
    XOR R8, R8
    XOR AL, AL
    XOR BL, BL
    MOV CL, BYTE[RSI]
.loop:
    CMP BYTE[RDI], 0
    JE  .exit
    CMP BYTE[RDI], CL
    JE  .equal
    INC RDI
    JMP .loop
.equal:
    CMP BYTE[RSI + R8], 0
    JE  .return
    MOV AL, BYTE[RDI + R8]
    MOV BL, BYTE[RSI + R8]
    CMP AL, BL
    JNE .reset
    INC R8
    JMP .equal
.reset:
    XOR R8, R8
    INC RDI
    JMP .loop
.return:
    MOV RAX, RDI
    RET
.exit:
    XOR RAX, RAX
    RET
