;;
;; strcasecmp.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Wed Feb 12 18:15:25 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Fri Feb 27 10:23:36 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strcasecmp

strcasecmp:
    XOR AL, AL
    XOR BL, BL
.loop:
    MOV AL, BYTE[RDI]
    MOV BL, BYTE[RSI]
    
    CMP AL, 0
    JE .exec
    CMP BL, 0
    JE .exec

    OR AL, 0x20
    OR BL, 0x20
    
    CMP AL, BL
    JNE .exec
    
    INC RDI
    INC RSI
    JMP .loop
.exec:
    MOVZX RAX, AL
    MOVZX RBX, BL
    SUB RAX, RBX
    RET
