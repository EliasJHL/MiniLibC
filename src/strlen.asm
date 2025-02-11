;;
;; strlen.asm for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/src
;;
;; Made by Elias Josué HAJJAR LLAUQUEN
;; Login   <elias-josue.hajjar-llauquen@epitech.eu>
;;
;; Started on  Mon Feb 10 22:08:59 2025 Elias Josué HAJJAR LLAUQUEN
;; Last update Wed Feb 11 12:36:08 2025 Elias Josué HAJJAR LLAUQUEN
;;

section .text
global strlen

strlen:
    xor rax, rax ;rax à 0
.next:
    cmp byte [rdi + rax], 0 ;check si byte est 0
    je .end ;si oui, exit
    inc rax ;rax++
    jmp .next ;recursive
.end:
    ret ;return rax (len)