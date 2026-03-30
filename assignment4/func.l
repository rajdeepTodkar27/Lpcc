%{
#include "y.tab.h"
#include<stdio.h>
#include<stdlib.h>
#include<string.h>
%}

%%
"sqrt"      return SQRT;
"strlen"    return STRLEN;
[0-9]+      { yylval = atoi(yytext); return NUMBER; }
\".*\"      { yylval = strlen(yytext)-2; return STRING; }
[ \t]       ;
\n          return 0;
.           return yytext[0];
%%

int yywrap() {
    return 1;
}
