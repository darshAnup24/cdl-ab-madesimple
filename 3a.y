%{
#include<stdio.h>
#include<stdlib.h>

int yylex();
void yyerror(char *s);

int depth=0;
%}

%token FOR IDEN NUM

%%

S : STMTS
  ;

STMTS : STMTS STMT
      |
      ;

STMT : I
     | E ';'
     ;

I : FOR '(' E ';' E ';' E ')'
    {
        depth++;

        if(depth==3)
            printf("3 Level Nested FOR Loop Detected\n");
    }
    BODY
    {
        depth--;
    }
  ;

BODY : '{' STMTS '}'
     ;

E : IDEN '=' NUM
  | IDEN '=' IDEN
  | IDEN '=' IDEN '+' NUM
  | IDEN '=' IDEN '-' NUM
  | IDEN '=' IDEN '+' IDEN
  | IDEN '=' IDEN '-' IDEN
  | IDEN '<' NUM
  | IDEN '>' NUM
  | IDEN '<' IDEN
  | IDEN '>' IDEN
  | IDEN '+' '+'
  | IDEN '-' '-'
  | IDEN
  ;

%%

void yyerror(char *s)
{
    printf("Invalid Program\n");
}

int main()
{
    yyparse();
    return 0;
}