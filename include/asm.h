/*
** asm.h for B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen in /home/elias/Documents/Epitech/MiniLibC/B-ASM-400-MPL-4-1-asmminilibc-elias-josue.hajjar-llauquen/include
**
** Made by Elias Josué HAJJAR LLAUQUEN
** Login   <elias-josue.hajjar-llauquen@epitech.eu>
**
** Started on  Tue Feb 11 12:21:47 2025 Elias Josué HAJJAR LLAUQUEN
** Last update Fri Feb 13 12:05:59 2025 Elias Josué HAJJAR LLAUQUEN
*/

#ifndef ASM_H_
# define ASM_H_
#include <stddef.h>

void start(void);
void redirect_all_stdout(void);
extern int (*my_strlen)(char *); 
extern char *(*my_strchr)(char *, int);
extern char *(*my_strrchr)(char *, int);
extern int (*my_strcmp)(const char *, const char *);
extern int (*my_strncmp)(const char *, const char *, size_t);
extern char *(*my_strstr)(const char *, const char *);
extern char *(*my_strpbrk)(const char *, const char *);
extern size_t (*my_strcspn)(const char *, const char *);
extern int (*my_strcasecmp)(const char *, const char *);
extern void *(*my_memset)(void *s, int c, size_t n);
extern void *(*my_memcpy)(void *dest, const void *src, size_t n);
extern void *(*my_memmove)(void *dest, const void *src, size_t n);

#endif /* !ASM_H_ */
