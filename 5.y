    %{
    #include<stdio.h>
    #include<stdlib.h>

    int yylex();
    void yyerror(char *s);
    %}

    %union
    {
    char *str;
    }
    %token INCLUDE
    %token INT MAIN RETURN PRINTF
    %token <str> ID NUM STR

    %%

    S : INCLUDE FUNC
        {
            printf("\nValid Program\n");
        }
    ;

    FUNC : INT MAIN '(' ')' '{' BODY RETURN NUM ';' '}'
    ;

    BODY : BODY STMT
        |
        ;

    STMT : DECL
        | ASSIGN
        | PRINT
        ;

    DECL : INT IDS ';'
        ;

    IDS : IDS ',' ID
        | ID
        ;

    ASSIGN : ID '=' NUM ';'
    {
            printf("MOV R0, %s\n",$3);
            printf("MOV %s, R0\n",$1);
    }

        | ID '=' ID '+' ID ';'
        {
                printf("MOV R0, %s\n",$3);
                printf("ADD R0, %s\n",$5);
                printf("MOV %s, R0\n",$1);
        }
        ;

    PRINT : PRINTF '(' STR ',' ID ')' ';'
        {
                printf("PRINT %s\n",$5);
        }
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