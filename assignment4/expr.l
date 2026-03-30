%{
#include "y.tab.h"
#include<stdio.h>
#include<stdlib.h>
%}

%%
"sin"     return SIN;
"cos"     return COS;
"tan"     return TAN;
"sqrt"    return SQRT;

[0-9]+    { yylval = atoi(yytext); return NUMBER; }

[ \t]     ;
\n        return 0;

.         return yytext[0];
%%

int yywrap() {
    return 1;
}