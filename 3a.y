%{
    #include<stdio.h>
    #include<stdlib.h>
%}

%token IDENTIFIER

%%
input:IDENTIFIER { printf("Valid Identifier\n"); exit(0);}
    | error      { printf("Invalid Identifier\n"); exit(0);}
    ;
%%

int main(){
    printf("Enter an Identifier:");
    yyparse();
    return 0;
}

int yyerror(char *s){
    return 0;
}
