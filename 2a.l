%{
    #include<stdio.h>
    int v=0,c=0;

%}

%%

[aeiouAEIOU] {v++;}
[a-zA-Z] {c++;}
.|\n  ;
%%

int main(){
    printf("Enter a string (press ctrl+D):");
    yylex();
    printf("vowels: %d, consonants: %d\n",v,c);
    return 0;

}

int yywrap(void){
    return 1;

}