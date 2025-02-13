;;
;; strncmp.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Tue Feb 11 20:18:38 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Fri Feb 13 14:29:24 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strncmp

strncmp:
    XOR AL, AL
    XOR BL, BL
.loop:
    CMP RDX, 0
    JE .return

    MOV AL, BYTE[RDI]
    MOV BL, BYTE[RSI]
    
    CMP AL, 0
    JE .exec
    CMP BL, 0
    JE .exec
    
    CMP AL, BL
    JNE .exec
    
    INC RDI
    INC RSI
    DEC RDX
    JMP .loop
.exec:
    MOVZX RAX, AL
    MOVZX RBX, BL
    SUB RAX, RBX
    RET
.return:
    XOR RAX, RAX
    RET
