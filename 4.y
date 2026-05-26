%{
#include<stdio.h>
#include<stdlib.h>
#include<string.h>
int yylex();
void yyerror(char *s);
int temp = 1;
int triple = 0;
char* newtemp()
{
    char *t = (char*)malloc(10);
    sprintf(t,"t%d",temp++);
    return t;
}
%}
%union
{
    char *str;
}
%token <str> ID NUM
%type <str> E T F
%%

S : STMTS
  ;

STMTS : STMTS STMT
      | STMT
      ;
STMT  : ID '=' E ';'    
    {
        printf("\nTAC\n");
        printf("%s = %s\n",$1,$3);
        printf("\nQuadruple\n");
        printf("= , %s , - , %s\n",$3,$1);
        printf("\nTriple\n");
        printf("%d : = (%d) -\n",triple,triple-1);
    }
  ;
E : E '+' T
    {
        char *t = newtemp();
        printf("\nTAC : %s = %s + %s\n",t,$1,$3);
        printf("Quadruple : + , %s , %s , %s\n",$1,$3,t);
        printf("Triple : %d : + %s %s\n",triple,$1,$3);
        triple++;
        $$ = t;
    }
  | E '-' T
    {
        char *t = newtemp();
        printf("\nTAC : %s = %s - %s\n",t,$1,$3);
        printf("Quadruple : - , %s , %s , %s\n",$1,$3,t);
        printf("Triple : %d : - %s %s\n",triple,$1,$3);
        triple++;
        $$ = t;
    }
  | T { $$ = $1; }
  ;
T : T '*' F
    {
        char *t = newtemp();
        printf("\nTAC : %s = %s * %s\n",t,$1,$3);
        printf("Quadruple : * , %s , %s , %s\n",$1,$3,t);
        printf("Triple : %d : * %s %s\n",triple,$1,$3);
        triple++;
        $$ = t;
    }
  | T '/' F
    {
        char *t = newtemp();
        printf("\nTAC : %s = %s / %s\n",t,$1,$3);
        printf("Quadruple : / , %s , %s , %s\n",$1,$3,t);
        printf("Triple : %d : / %s %s\n",triple,$1,$3);
        triple++;
        $$ = t;
    }
  | F { $$ = $1; }
  ;
F : '(' E ')'
    {
        $$ = $2;
    }
  | ID  { $$ = $1; }
  | NUM { $$ = $1; }
  ;
%%
void yyerror(char *s)
{
    printf("Invalid Expression\n");
}
extern FILE *yyin;

int main()
{
    yyin = fopen("input.txt", "r");

    if(yyin == NULL)
    {
        printf("Cannot open file\n");
        return 1;
    }

    yyparse();

    fclose(yyin);

    return 0;
}