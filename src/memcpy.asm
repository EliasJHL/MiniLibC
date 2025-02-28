;;
;; memcpy.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Wed Feb 12 19:32:46 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Sat Feb 28 10:37:50 2025 Elias Josué HAJJAR LLAUQUEN
;;
;; 1 rdi - 2 rsi - 3 rdx - 4rcx - 5 r8 - 6 r9

section .text
global memcpy

memcpy:
    XOR AL, AL
    XOR R8, R8
.loop:
    CMP RDX, 0
    JE .exit

    MOV AL, BYTE[RSI + R8]
    MOV BYTE[RDI + R8], AL

    INC R8
    DEC RDX
    JMP .loop
.exit:
    MOV RAX, RDI
    RET
    