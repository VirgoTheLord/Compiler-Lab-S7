%{
#include <stdio.h>
#include <string.h>
#include <ctype.h>

FILE *fpout;

char *keywords[] = {
    "break","case","char","const","continue","default","do",
    "else","enum","float","for","goto","if","int","return",
    "sizeof","static","struct","switch","union",
    "void","while", NULL
};

int isKeyword(const char* word) {
    for (int i = 0; keywords[i] != NULL; i++) {
        if (strcmp(keywords[i], word) == 0)
            return 1;
    }
    return 0;
}
%}

%%

"#"[a-zA-Z]+              { fprintf(fpout, "Preprocessor Directive: %s\n", yytext); }

[0-9]+                    { fprintf(fpout, "Number: %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*    {
                            if (isKeyword(yytext))
                                fprintf(fpout, "Keyword: %s\n", yytext);
                            else
                                fprintf(fpout, "Identifier: %s\n", yytext);
                          }

[+\-*/=<>]                { fprintf(fpout, "Operator: %s\n", yytext); }

[;:,(){}[\]]              { fprintf(fpout, "Separator: %s\n", yytext); }

[ \t\n]+                  /* Ignore whitespace */

.                         /* Ignore everything else */

%%

int main() {
    FILE *fpin = fopen("input.txt", "r");
    if (!fpin) {
        printf("Error: input.txt not found!\n");
        return 1;
    }
    fpout = fopen("output.txt", "w");
    yyin = fpin;
    yylex();
    fclose(fpin);
    fclose(fpout);
    printf("Lexical analysis completed. Check output.txt\n");
    return 0;
}

int yywrap(void) {
    return 1;
}
