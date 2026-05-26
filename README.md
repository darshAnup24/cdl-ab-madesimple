# CDL-AB-MadeSimple

A collection of Lex and Yacc programs for compiler design and language processing exercises.

## Project Structure

- `.l` files: Lex (Lexical Analyzer) source files
- `.y` files: Yacc (Yet Another Compiler Compiler) source files
- `input.txt`: Sample input file for testing

## Prerequisites

Install the required tools:

```bash
# On Ubuntu/Debian
sudo apt-get install flex bison build-essential

# On macOS
brew install flex bison
```

Verify installation:
```bash
flex --version
bison --version
```

## How to Compile and Run Programs

### Compile Lex and Run only lex file

```bash
lex file.l
gcc lex.yy.c 
./a.out
```
### Compile Lex and Yacc files together:

```bash
lex file.l
yacc -d file.y
gcc lex.yy.c y.tab.c -ll
./a.out
```

### Example with specific files:

```bash
lex 1a.l
yacc -d 1b.y
gcc lex.yy.c y.tab.c -ll -o a.out
./a.out
```

### Command breakdown:

- `lex file.l` - Generate lexer C code from lex file
- `yacc -d file.y` - Generate parser C code from yacc file (with header file)
- `gcc lex.yy.c y.tab.c -ll -o a.out` - Compile both generated files with lex library
- `./a.out` - Run the compiled executable

## Quick Reference

| Command | Purpose |
|---------|---------|
| `lex file.l` | Generate lexer C code from lex file |
| `yacc -d file.y` | Generate parser C code with header file |
| `gcc lex.yy.c y.tab.c -ll -o a.out` | Compile both lex and yacc output |
| `./a.out` | Run the compiled program |

## Cleaning Up

Remove generated files:

```bash
rm -f lex.yy.c y.tab.c y.tab.h output
```

## Notes

- Always use `bison -d` flag to generate header files needed by lex
- Lex generates `lex.yy.c`, Yacc generates `y.tab.c`
- Place `#include "y.tab.h"` in your .l file when using both Lex and Yacc
- Use `input.txt` as sample input for testing

## License

This project is provided as-is for educational purposes.
