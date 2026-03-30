
yacc -d expr.y
lex expr.l
gcc lex.yy.c y.tab.c -o expr
./expr


yacc -d func.y
lex func.l
gcc lex.yy.c y.tab.c -lm -o func
./func

yacc -d var.y
lex var.l
gcc lex.yy.c y.tab.c -o var
./var

