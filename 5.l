%{
#include "y.tab.h"
#include <string.h>
%}
%%
"#include<stdio.h>"     { return INCLUDE; }
"int"                   { return INT; }
"main"                  { return MAIN; }
"return"                { return RETURN; }
"printf"                { return PRINTF; }
[0-9]+                  { yylval.str = strdup(yytext); return NUM; }
\"[^\"]*\"              { yylval.str = strdup(yytext); return STR; }
[a-zA-Z_][a-zA-Z0-9_]* { yylval.str = strdup(yytext); return ID;  }
"+"     { return '+'; }
"="     { return '='; }
";"     { return ';'; }
","     { return ','; }
"("     { return '('; }
")"     { return ')'; }
"{"     { return '{'; }
"}"     { return '}'; }
[ \t\n] ;
.       ;

int yywrap() { return 1; }
