%{
#include<stdio.h>
#include<stdlib.h>
#include<math.h>

int yylex();
int yyerror(char *s);
%}

%token NUMBER SIN COS TAN SQRT

%%

S : E { printf("Result = %d\n", $1); }
  ;

E : E '+' T   { $$ = $1 + $3; }
  | E '-' T   { $$ = $1 - $3; }
  | T
  ;

T : T '*' P   { $$ = $1 * $3; }
  | T '/' P   { $$ = $1 / $3; }
  | P
  ;

P : F '^' P   { $$ = (int)pow($1, $3); }
  | F
  ;

F : '(' E ')' { $$ = $2; }
  | '[' E ']' { $$ = $2; }
  | '{' E '}' { $$ = $2; }

  | SQRT '(' E ')' { $$ = (int)sqrt($3); }

  | SIN '(' E ')'  { $$ = (int)sin($3); }
  | COS '(' E ')'  { $$ = (int)cos($3); }
  | TAN '(' E ')'  { $$ = (int)tan($3); }

  | NUMBER
  ;

%%

int main() {
    printf("Enter expression: ");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Error: %s\n", s);
    return 0;
}