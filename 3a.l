%{
#include "y.tab.h"
%}

%%

"for"      return FOR;

[0-9]+     return NUM;

[a-zA-Z_][a-zA-Z0-9_]*   return IDEN;

"=" return '=';
"+" return '+';
"-" return '-';
"<" return '<';
">" return '>';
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