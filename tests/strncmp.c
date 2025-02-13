/*
** strncmp.c for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/tests
**
** Made by Elias Josué HAJJAR LLAUQUEN
** Login   <elias-josue.hajjar-llauquen@epitech.eu>
**
** Started on  Thu Feb 13 14:31:20 2025 Elias Josué HAJJAR LLAUQUEN
** Last update Fri Feb 13 14:32:04 2025 Elias Josué HAJJAR LLAUQUEN
*/

#include <criterion/criterion.h>
#include <criterion/redirect.h>
#include "../include/asm.h"
#include <string.h>

Test(error_strncmp_1, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello, World!";
    char compare[] = "HelloW";

    cr_assert_eq(my_strncmp(buffer, compare, 5), strncmp(buffer, compare, 5));
}

Test(error_strncmp_2, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello, test, test, test";

    cr_assert_eq(my_strncmp(buffer, buffer, 5), strncmp(buffer, buffer, 5));
}

Test(error_strncmp_3, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello WORLD!";
    char compare[] = "HelloORLD!";

    cr_assert_eq(my_strncmp(buffer, compare, 2), strncmp(buffer, compare, 2));
}