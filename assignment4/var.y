%{
#include<stdio.h>
#include<stdlib.h>
int yylex();
int yyerror(char *s);
%}

%token A N U

%%
a : A a1
  ;

a1 : A a1
   | N a1
   | U a1
   | /* empty */
   ;
%%

int main() {
    printf("Enter variable name: ");
    if(yyparse() == 0) {
        printf("Valid Variable\n");
    }else{
        printf("Invalid Variable\n");
    }
    return 0;
}

int yyerror(char *s) {
    printf("Error: %s\n", s);
    return 0;
}