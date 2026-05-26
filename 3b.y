%{
#include<stdio.h>
#include<stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token INT FLOAT CHAR VOID RETURN
%token ID NUM

%%

S : FUNC
    {
        printf("Valid Function Definition\n");
    }
  ;

FUNC : T ID '(' PARAM ')' BODY
     ;

T : INT
  | FLOAT
  | CHAR
  | VOID
  ;

PARAM : PARAM ',' P
      | P
      |
      ;

P : T ID
  ;

BODY : '{' STMTS RET '}'
     ;

STMTS : STMTS STMT
      |
      ;

STMT : DECL
     | E ';'
     ;

DECL : T ID ';'
     ;

RET : RETURN E ';'
    | 
    ;

E : ID '=' NUM
  | ID '=' ID
  | ID '=' ID '+' NUM
  | ID '=' ID '-' NUM
  | ID '=' ID '+' ID
  | ID '=' ID '-' ID
  | ID
  | NUM
  ;

%%

void yyerror(const char *s)
{
    printf("Invalid Function\n");
}

int main()
{
    yyparse();
    return 0;
}