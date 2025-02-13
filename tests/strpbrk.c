/*
** strpbrk.c for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/tests
**
** Made by Elias Josué HAJJAR LLAUQUEN
** Login   <elias-josue.hajjar-llauquen@epitech.eu>
**
** Started on  Thu Feb 13 12:01:09 2025 Elias Josué HAJJAR LLAUQUEN
** Last update Fri Feb 13 14:23:55 2025 Elias Josué HAJJAR LLAUQUEN
*/

#include <criterion/criterion.h>
#include <criterion/redirect.h>
#include "../include/asm.h"
#include <string.h>

Test(error_strpbrk_1, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello, World!";

    cr_assert_eq(my_strpbrk(buffer, "o"), strpbrk(buffer, "o"));
}

Test(error_strpbrk_2, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello, test, test, test";

    cr_assert_eq(my_strpbrk(buffer, "o"), strpbrk(buffer, "o"));
}

Test(error_strpbrk_3, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello WORLD!";

    cr_assert_eq(my_strpbrk(buffer, "o"), strpbrk(buffer, "o"));
}