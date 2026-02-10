# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: nchok <nchok@student.42kl.edu.my>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2023/11/09 14:54:47 by nchok             #+#    #+#              #
#    Updated: 2023/11/20 18:34:55 by nchok            ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = libftprintf.a

LIBFT = libft/libft.a

SRCS = ft_number.c \
		ft_string.c \
		ft_printf.c \

OBJS = $(SRCS:.c=.o)

FLAGS = -Wall -Werror -Wextra

CC = gcc

RM = rm -f

AR = ar rcs

all: $(NAME)

$(NAME): $(OBJS)
	make -C ./libft
	make bonus -C ./libft
	cp $(LIBFT) $(NAME)
	$(AR) $(NAME) $(OBJS)
# $(CC) $(CFLAGS) main.c $(NAME)

# %.o: %.c
# 	$(CC) $(CFLAGS) -c $< -o $@

clean:
	make clean -C ./libft
	$(RM) $(OBJS)

fclean: clean
	make  fclean -C ./libft
	$(RM) $(NAME)

re: fclean all

.PHONY: .c all clean fclean re
