;;
;; strncmp.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Tue Feb 11 20:18:38 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Wed Feb 11 20:42:44 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global my_strncmp

my_strncmp:
    XOR R8, R8
    XOR AL, AL
    XOR BL, BL
    MOV R8, 1
.loop:
    CMP BYTE[RDI], 0
    JE .exec
    CMP BYTE[RSI], 0
    JE .exec

    CMP R8, RDX
    JG .exec
    JE .exec
    
    CMP AL, BL
    JNE .exec
    
    INC R8
    INC RDI
    INC RSI
    JMP .loop
.exec:
    XOR RAX, RAX
    MOV AL, BYTE[RDI]
    SUB AL, BYTE[RSI]
    RET
