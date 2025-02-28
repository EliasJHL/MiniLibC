/*
** main.c for B-ASM-400-MPL-4-1-bsasmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-bsasmminilibc-elias-josue.hajjar-llauquen
**
** Made by Elias Josué HAJJAR LLAUQUEN
** Login   <elias-josue.hajjar-llauquen@epitech.eu>
**
** Started on  Mon Feb 10 14:57:38 2025 Elias Josué HAJJAR LLAUQUEN
** Last update Sat Feb 28 18:19:22 2025 Elias Josué HAJJAR LLAUQUEN
*/

#include <criterion/criterion.h>
#include <criterion/redirect.h>
#include "../include/asm.h"
#include <dlfcn.h>
#include <stdio.h>

int (*my_strlen)(char *); 
char *(*my_strchr)(char *, int);
char *(*my_strrchr)(char *, int);
int (*my_strcmp)(const char *, const char *);
int (*my_strncmp)(const char *, const char *, size_t);
char *(*my_strstr)(const char *, const char *);
char *(*my_strpbrk)(const char *, const char *);
size_t (*my_strcspn)(const char *, const char *);
int (*my_strcasecmp)(const char *, const char *);
void *(*my_memset)(void *s, int c, size_t n);
void *(*my_memcpy)(void *dest, const void *src, size_t n);
void *(*my_memmove)(void *dest, const void *src, size_t n);

void redirect_all_stdout(void)
{
    start();
    cr_redirect_stdout();
    cr_redirect_stderr();
}

void start(void) {
    void *handle = dlopen("./libasm.so", RTLD_LAZY);
    if (!handle) {
        return;
    }
    my_strlen = dlsym(handle, "strlen");
    my_strchr = dlsym(handle, "strchr");
    my_strrchr = dlsym(handle, "strrchr");
    my_strcmp = dlsym(handle, "strcmp");
    my_strncmp = dlsym(handle, "strncmp");
    my_strstr = dlsym(handle, "strstr");
    my_strpbrk = dlsym(handle, "strpbrk");
    my_strcspn = dlsym(handle, "strcspn");
    my_strcasecmp = dlsym(handle, "strcasecmp");
    my_memset = dlsym(handle, "memset");
    my_memcpy = dlsym(handle, "memcpy");
    my_memmove = dlsym(handle, "memmove");
}