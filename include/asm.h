/*
** asm.h for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/include
**
** Made by Elias Josué HAJJAR LLAUQUEN
** Login   <elias-josue.hajjar-llauquen@epitech.eu>
**
** Started on  Tue Feb 11 12:21:47 2025 Elias Josué HAJJAR LLAUQUEN
** Last update Fri Feb 13 11:04:34 2025 Elias Josué HAJJAR LLAUQUEN
*/

#ifndef ASM_H_
# define ASM_H_
#include <stddef.h>

int strlen(char *); 
char *strchr(char *, int);
char *strrchr(char *, int);
int strcmp(const char *, const char *);
int strncmp(const char *, const char *, size_t);
char *strstr(const char *, const char *);
char *strpbrk(const char *, const char *);
size_t strcspn(const char *, const char *);
int strcasecmp(const char *, const char *);
void *memset (void *s, int c, size_t n);
void *memcpy(void *dest, const void *src, size_t n);
void *memmove(void *dest, const void *src, size_t n);

#endif /* !ASM_H_ */
