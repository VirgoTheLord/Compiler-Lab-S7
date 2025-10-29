%{
    #include"3b.tab.h"
%}

%%
[0-9]+ {return NUMBER;}
[ \t\n] ;

"(" {return '(';}
")" {return ')';}
"+" {return '+';}
"-" {return '-';}
"*" {return '*';}
"/" {return '/';}

. {return yytext[0];}
%%

int yywrap(void){
    return 1;
}