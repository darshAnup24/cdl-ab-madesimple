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

## How to Compile and Run Lex Files

### Compiling a Lex file:

```bash
# Generate C code from lex file
flex filename.l

# Compile the generated C code
gcc lex.yy.c -o output

# Run the program
./output
```

### Example:
```bash
flex 1a.l
gcc lex.yy.c -o lexer
./lexer
```

## How to Compile and Run Yacc Files

### Compiling a Yacc file:

```bash
# Generate C code from yacc file
bison -d filename.y

# Compile the generated C code with lex
gcc y.tab.c -o output

# Run the program
./output
```

### Example:
```bash
bison -d 1b.y
gcc y.tab.c -o parser
./parser
```

## How to Compile Combined Lex and Yacc Programs

For programs that use both Lex and Yacc:

```bash
# Generate Yacc C code
bison -d filename.y

# Generate Lex C code
flex filename.l

# Compile together
gcc y.tab.c lex.yy.c -o output

# Run
./output
```

## Quick Reference

| Command | Purpose |
|---------|---------|
| `flex file.l` | Generate lexer from lex file |
| `bison -d file.y` | Generate parser from yacc file |
| `gcc -o output file1.c file2.c` | Compile C files |
| `./output` | Run compiled program |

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
