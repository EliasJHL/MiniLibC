##
## Makefile for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen
##
## Made by Elias Josué HAJJAR LLAUQUEN
## Login   <elias-josue.hajjar-llauquen@epitech.eu>
##
## Started on  Mon Feb 10 22:07:08 2025 Elias Josué HAJJAR LLAUQUEN
## Last update Sat Feb 28 18:00:45 2025 Elias Josué HAJJAR LLAUQUEN
##

NAME	=	libasm.so

UNIT_TEST_NAME	=	unit_tests

OBJ	=	$(SRC:.asm=.o)
SRC-CRIT	=	$(wildcard tests/*.c)
OBJ-CRIT	=	$(SRC-CRIT:./tests/.c=./tests/.o)

ASM	=	nasm

LDFLAGS	=	-fPIC -shared -z noexecstack
CFLAGS	=	-fno-builtin
COVERAGE_FLAGS	=	--coverage -lcriterion -ldl
ASMFLAGS	=	-f elf64 -g
LDFLAGS		=	-shared

SRC	=	$(wildcard src/*.asm)

all:	$(NAME)

$(NAME):	$(OBJ)
	$(LD) $(LDFLAGS) -o $(NAME) $(OBJ)

%.o:	%.asm
	$(ASM) $(ASMFLAGS) -o $@ $<

re:	fclean all

clean:
	$(RM) -f $(OBJ)
	$(RM) -f *.gcno
	$(RM) -f *.gcda
	$(RM) -f *.gcov 

fclean: clean
	$(RM) -f $(NAME)
	$(RM) -f $(UNIT_TEST_NAME)

test_run:	all $(OBJ-CRIT)
	@$(CC) $(LDFLAGS) -o $(NAME) $(OBJ) -L. -lcriterion
	@$(CC) $(CFLAGS) $(COVERAGE_FLAGS) -o $(UNIT_TEST_NAME) $(OBJ-CRIT)