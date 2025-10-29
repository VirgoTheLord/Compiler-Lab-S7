%{
    #include<stdio.h>
%}

%%

([a-zA-Z0-9][a-zA-Z0-9._]*)@([a-zA-Z0-9]+)\.com {printf("Valid email");}
.* {printf("Invalid Email");}

%%

int main(){
    printf("Enter email:");
    yylex();
    return 0;
}

int yywrap(void){
    return 1;
}