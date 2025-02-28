/*
** strstr.c for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/tests
**
** Made by Elias Josué HAJJAR LLAUQUEN
** Login   <elias-josue.hajjar-llauquen@epitech.eu>
**
** Started on  Thu Feb 13 12:03:27 2025 Elias Josué HAJJAR LLAUQUEN
** Last update Sat Feb 28 18:15:22 2025 Elias Josué HAJJAR LLAUQUEN
*/

#include <criterion/criterion.h>
#include <criterion/redirect.h>
#include "../include/asm.h"
#include <string.h>

Test(error_strstr_1, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello, World!";

    cr_assert_eq(my_strstr(buffer, "llo"), strstr(buffer, "llo"));
}

Test(error_strstr_2, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hello, test, test, test";

    cr_assert_eq(my_strstr(buffer, "llo"), strstr(buffer, "llo"));
}

Test(error_strstr_3, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "\nHello WORLD!";

    cr_assert_eq(my_strstr(buffer, "\nllo"), strstr(buffer, "\nllo"));
}

Test(error_strstr_4, exit_code, .init=redirect_all_stdout)
{
    char buffer[] = "Hell WORLD!\tHello WORLD!";

    cr_assert_eq(my_strstr(buffer, "llo"), strstr(buffer, "llo"));
}