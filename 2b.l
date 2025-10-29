%{
    #include<stdio.h>
    int chars=0,words=0,lines=0;
    
%}

%%

\n {lines++;}
[ \t]+ 
[a-zA-Z0-9]+ {words++,chars+=yyleng;}
.
%%

int main(){
    yyin=fopen("input.txt","r");
    yylex();
    fclose(yyin);
    if(words > 0 || chars > 0){
        lines++;
    }
    printf("Characters: %d\n Words: %d\n Lines: %d\n",chars,words,lines);
    return 0;

}

int yywrap(void){
    return 1;
}