NAME = libasm.a

SRC =   ft_strlen.s \
        ft_strcpy.s \
        ft_strcmp.s \
        ft_write.s  \
        ft_read.s   \
        ft_strdup.s

OBJ = $(SRC:.s=.o)

all: $(NAME)

$(NAME): $(OBJ)
        ar rcs $(NAME) $(OBJ)

%.o: %.s
        nasm -f elf64 $< -o $@

clean:
        rm -f $(OBJ)

fclean: clean
        rm -f $(NAME) a.out

re: fclean all

test: $(NAME) main.c
        gcc -Wall -Wextra -Werror main.c $(NAME)

.PHONY: all clean fclean re test