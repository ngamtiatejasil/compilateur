CC = gcc

.PHONY: all clean 

all: compilateur

compilateur: src/symbol_table.c src/lex.yy.c
	$(CC) -Isrc -o $@ src/symbol_table.c src/lex.yy.c -lfl

src/symbol_table.c src/symbol_table.h: src/parser.y
	bison -d -o src/symbol_table.c src/parser.y

src/lex.yy.c: src/lexer.l src/symbol_table.h
	flex -o src/lex.yy.c src/lexer.l

tokens: src/lex.yy.c
	$(CC) -Isrc -DLEXER_TEST -DAFFICHER_TOKENS -o tokens src/lex.yy.c -lfl
clean:
	rm -f compilateur tokens symbol_table.c symbol_table.h src/symbol_table.c src/symbol_table.h src/lex.yy.c