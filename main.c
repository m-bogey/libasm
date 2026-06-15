#include <stdio.h>
#include <string.h> //strlen
#include <errno.h>
#include <stdlib.h> // free
#include "libasm.h"

int main()
{
        char    dst[100];
        char    buffer[100];

        printf("=== strlen ===\n");
        printf("libc    : %zu\n", strlen("bonjour"));
        printf("libasm  : %zu\n", ft_strlen("bonjour"));

        printf("\n=== strcpy ===\n");
        ft_strcpy(dst, "hello world");
        printf("%s\n", dst);

        printf("\n=== strcmp ===\n");
        printf("libc    : %d\n", strcmp("abc", "abd"));
        printf("libasm  : %d\n", ft_strcmp("abc", "abd"));


        printf("\n=== write ===\n");
        ft_write(1, "Hello from ft_write\n", 20);

        printf("\n=== read ===\n");
        printf("Tape quelque chose : ");
        ft_read(0, buffer, sizeof(buffer) - 1);
        buffer[99] = '\0';
        printf("Lu : %s\n", buffer);

        printf("\n=== strdup ===\n");
        char *dup = ft_strdup("je suis duplique");
        if (dup)
        {
                printf("%s\n", dup);
                free(dup);
        }
}