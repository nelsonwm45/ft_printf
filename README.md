# ft_printf

A custom implementation of the C standard library `printf` function. This project mimics the original's behavior for specific format specifiers, providing a deep dive into variadic functions and C's native types.


## Learning Objectives

-   Manage **variadic arguments** using `stdarg.h` (`va_start`, `va_arg`, `va_end`).
-   Parse strings and handle data type formatting.
-   Understand memory addresses and number system conversions (Hexadecimal).

## Scope

### Supported Conversions

The function supports the following conversion specifiers:

-   `%c` - Prints a single character.
-   `%s` - Prints a string (as defined by the common C convention).
-   `%p` - The `void *` pointer argument has to be printed in hexadecimal format.
-   `%d` - Prints a decimal number (base 10).
-   `%i` - Prints an integer in base 10.
-   `%u` - Prints an unsigned decimal (base 10) number.
-   `%x` - Prints a number in hexadecimal (base 16) lowercase format.
-   `%X` - Prints a number in hexadecimal (base 16) uppercase format.
-   `%%` - Prints a percent sign.

### Out of Scope

-   Buffer management (original printf uses a buffer).
-   Field width, precision, and flags (e.g., `-`, `0`, `.`, `#`, `+`, space).

## Getting Started

### Prerequisites

-   `gcc` compiler
-   `make`

### Installation & Usage

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/nelsonwm45/ft_printf.git
    cd ft_printf
    ```

2.  **Build the library:**
    ```bash
    make
    ```
    This will generate the `libftprintf.a` library file.

3.  **Use in your project:**
    Include the header and link the library when compiling your code.

    *main.c*
    ```c
    #include "ft_printf.h"

    int main(void)
    {
        ft_printf("Hello %s, today is %d percent luck!\n", "World", 100);
        return (0);
    }
    ```

    *Compile and run:*
    ```bash
    gcc main.c libftprintf.a -o my_program
    ./my_program
    ```