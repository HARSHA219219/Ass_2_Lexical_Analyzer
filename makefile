lexer:
	flex minic.l
	gcc lex.yy.c -o minic -lfl

clean:
	rm -f lex.yy.c minic
