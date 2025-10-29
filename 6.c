#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>

const char* input;
char lookahead;

void next(){
    lookahead = *input++;
}

void error(){
    printf("Syntax Error");
    exit(1);
}

void E();
void Eprime();
void T();
void Tprime();
void F();

void E(){
    T();
    Eprime();
}

void Eprime(){
    if(lookahead=='+'){
        next();
        T();
        Eprime();
    }

}
void T(){
    F();
    Tprime();
}

void Tprime(){
    if(lookahead=='*'){
        next();
        F();
        Tprime();
    }
}
void F(){
    if(lookahead == '('){
        next();
        E();
        if(lookahead==')'){
            next();
        }
        else{
            error();
        }
    }
    else if(isalpha(lookahead)){
        next();
    }
    else{
        error();
    }

}

int main(){
    char expr[100];
    printf("Enter expression");
    scanf("%s",expr);
    input=expr;
    next();
    E();

    if(lookahead=='\0'){
        printf("Valid expression");
    }
    else{
        error();
    }
    return 0;
}