%{
    #include"3a.tab.h"
%}

%%
[a-zA-Z_][a-zA-Z0-9_]* {return IDENTIFIER;}
.   {return yyerror("Invalid Identifier");}
\n ;
%%

int yywrap(void){
    return 1;
}