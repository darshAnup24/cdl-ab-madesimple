%{
#include "y.tab.h"
%}

%%

"int"      return INT;
"float"    return FLOAT;
"char"     return CHAR;
"void"     return VOID;

[0-9]+     return NUM;

[a-zA-Z_][a-zA-Z0-9_]*   return ID;

"=" return '=';
"+" return '+';
"-" return '-';

"," return ',';
";" return ';';

"(" return '(';
")" return ')';
"{" return '{';
"}" return '}';

[ \t\n] ;

. ;

%%

int yywrap()
{
    return 1;
}