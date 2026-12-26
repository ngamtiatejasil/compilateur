CC = gcc

.PHONY: all clean

all: compilateur

compilateur: parser.tab.c lex.yy.c
	$(CC) -o $@ parser.tab.c lex.yy.c -lfl

parser.tab.c parser.tab.h: src/parser.y
	bison -d -o parser.tab.c src/parser.y

lex.yy.c: src/lexer.l parser.tab.h
	flex -o lex.yy.c src/lexer.l

clean:
	rm -f compilateur symbol_table.c symbol_table.h lex.yy.c