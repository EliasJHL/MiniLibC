;;
;; strcmp.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Tue Feb 11 19:35:20 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Thu Feb 12 17:58:49 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strcmp

strcmp:
    XOR AL, AL
    XOR BL, BL
.loop:
    CMP BYTE[RDI], 0
    JE .exec
    CMP BYTE[RSI], 0
    JE .exec

    MOV AL, BYTE[RDI]
    MOV BL, BYTE[RSI]
    
    CMP AL, BL
    JNE .exec
    
    INC RDI
    INC RSI
    JMP .loop
.exec:
    MOV AL, BYTE[RDI]
    SUB AL, BYTE[RSI]
    CMP AL, 0
    JL .minus
    JG .sup
    XOR RAX, RAX
    RET
.sup:
    XOR RAX, RAX
    MOV AL, 1
    RET
.minus:
    XOR RAX, RAX
    MOV AL, -1
    RET
    