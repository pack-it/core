%{
    #include <stdio.h>
    #include <ctype.h>

    int yylex();
    int yyerror();
%}

%token NUMBER

%left '+' '-'
%left '*' '/' '%'
%right UMINUS

%start prog
%%
prog: expression '\n'
    {
        printf("%d\n", $1);
        YYACCEPT;
    }
    ;

expression: NUMBER { $$ = $1; }
    | '-' expression %prec UMINUS { $$ = -$2; }
    | '(' expression ')' { $$ = $2; }
    | expression '+' expression { $$ = $1 + $3; }
    | expression '-' expression { $$ = $1 - $3; }
    | expression '*' expression { $$ = $1 * $3; }
    | expression '/' expression { $$ = $1 / $3; }
    | expression '%' expression { $$ = $1 % $3; }
    ;
%%

int yylex() {
    int c;

    // Skip whitespaces
    while ((c = getchar()) == ' ');

    // If c is digit, read consecutive digits into number value
    if (isdigit(c)) {
        yylval = c - '0';

        while (isdigit(c = getchar())) {
            yylval = yylval * 10 + (c - '0');
        }
        ungetc(c, stdin);
        return NUMBER;
    }

    // Return other characters
    return c;
}

int yyerror(char *s) {
    printf("Invalid expression\n");
    return 0;
}

int main() {
    yyparse();
    return 0;
}
