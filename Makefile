##
## Makefile for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen
##
## Made by Elias Josué HAJJAR LLAUQUEN
## Login   <elias-josue.hajjar-llauquen@epitech.eu>
##
## Started on  Mon Feb 10 22:07:08 2025 Elias Josué HAJJAR LLAUQUEN
## Last update Wed Feb 11 17:36:20 2025 Elias Josué HAJJAR LLAUQUEN
##

NAME	=	libasm.so

UNIT_TEST_NAME	=	unit_tests

OBJ	=	$(SRC:.asm=.o)

ASM	=	nasm

CFLAGS	=	-fPIC -shared -z noexecstack
COVERAGE_FLAGS	=	--coverage -lcriterion -ftest-coverage -fprofile-arcs
ASMFLAGS	=	-f elf64 -g

SRC	=	$(wildcard src/*.asm)

all:	$(NAME)

$(NAME):	$(OBJ)
	$(CC) $(CFLAGS) -o $(NAME) $(OBJ) $(COVERAGE_FLAGS)

%.o:	%.asm
	$(ASM) $(ASMFLAGS) $< -o $@

re:	fclean all

clean:
	$(RM) -f $(OBJ)
	$(RM) -f *.gcno
	$(RM) -f *.gcda	
	$(RM) -f *.gcov

fclean: clean
	$(RM) -f $(NAME)
	$(RM) -f $(UNIT_TEST_NAME)

tests_run:
	$(CC) -o unit_tests tests/*.c -L. -lasm $(COVERAGE_FLAGS) &&	\
	./unit_tests &&	\
	gcovr --exclude tests/test_strlen.c --branches

test:
	$(MAKE)
	gcc main.c -L. -lasm