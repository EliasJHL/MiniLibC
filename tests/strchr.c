/*
** strchr.c for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/tests
**
** Made by Elias Josué HAJJAR LLAUQUEN
** Login   <elias-josue.hajjar-llauquen@epitech.eu>
**
** Started on  Thu Feb 13 12:00:08 2025 Elias Josué HAJJAR LLAUQUEN
** Last update Sat Feb 28 18:01:16 2025 Elias Josué HAJJAR LLAUQUEN
*/

#include <criterion/criterion.h>
#include <criterion/redirect.h>
#include "../include/asm.h"
#include <string.h>

Test(error_strchr_1, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello, World!";

    cr_assert_eq(my_strchr(buffer, 5), strchr(buffer, 5));
}

Test(error_strchr_2, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello, test, test, test";

    cr_assert_eq(my_strchr(buffer, 5), strchr(buffer, 5));
}

Test(error_strchr_3, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello\n WORLD!";

    cr_assert_eq(my_strchr(buffer, 5), strchr(buffer, 5));
}