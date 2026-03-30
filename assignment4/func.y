%{
#include<stdio.h>
#include<stdlib.h>
#include<math.h>

int yylex();
int yyerror(char *s);
%}

%token NUMBER SQRT STRLEN STRING

%%
S : SQRT '(' NUMBER ')'   { printf("Result: %d\n", (int)sqrt($3)); }
  | STRLEN '(' STRING ')' { printf("Result: %d\n", $3); }
  ;
%%

int main() {
    printf("Enter function: ");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Error: %s\n", s);
    return 0;
}
