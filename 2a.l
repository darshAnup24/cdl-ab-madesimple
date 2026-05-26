%{
#include<stdio.h>

int posint=0,negint=0,posfrac=0,negfrac=0;
%}

num     [0-9]
digit   {num}+

%%

-{digit}"."{digit}     negfrac++;

\+{digit}"."{digit}    posfrac++;

{digit}"."{digit}      posfrac++;

-{digit}               negint++;

\+{digit}              posint++;

"."{digit}                posfrac++;

{digit}                posint++;

[ \t\n] ;

. ;

%%

int yywrap()
{
    return 1;
}

int main()
{
    yylex();

    printf("Positive Integers = %d\n",posint);
    printf("Negative Integers = %d\n",negint);
    printf("Positive Fractions = %d\n",posfrac);
    printf("Negative Fractions = %d\n",negfrac);
}