/*
** test_strlen.c for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/tests
**
** Made by Elias Josué HAJJAR LLAUQUEN
** Login   <elias-josue.hajjar-llauquen@epitech.eu>
**
** Started on  Mon Feb 10 22:34:09 2025 Elias Josué HAJJAR LLAUQUEN
** Last update Wed Feb 11 21:43:41 2025 Elias Josué HAJJAR LLAUQUEN
*/

#include <criterion/criterion.h>
#include <criterion/redirect.h>
#include "../include/asm.h"

void redirect_all_stdout(void)
{
    cr_redirect_stdout();
    cr_redirect_stderr();
}

int my_strlen(void)
{
    return strlen("Hello");
}

Test(errors, exit_code, .init=redirect_all_stdout)
{
    cr_assert_eq(my_strlen(), 5);
}