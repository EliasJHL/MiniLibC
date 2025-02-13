;;
;; strcmp.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Tue Feb 11 19:35:20 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Fri Feb 13 14:30:48 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strcmp

strcmp:
    XOR AL, AL
    XOR BL, BL
.loop:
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
    JMP .loop
.exec:
    MOVZX RAX, AL
    MOVZX RBX, BL
    SUB RAX, RBX
    RET
    