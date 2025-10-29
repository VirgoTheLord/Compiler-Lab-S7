#include<stdio.h>
#include<ctype.h>
#include<string.h>


char keywords[22][10] = {
    "break","case","char","const","continue","default","do",
    "else","enum","float","for","goto","if","int","return", 
    "sizeof","static","struct","switch","union",
    "void", "while"
};

int isKeyword(char* word){
    for(int i=0;i<32;i++){
        if (strcmp(keywords[i],word)==0){
            return 1;
        }
    }
    return 0;
}

int main(){
    char ch,buffer[50];
    FILE *fpin,*fpout;
    int j=0;

    fpin=fopen("input.txt","r");
    fpout=fopen("output.txt","w");

    while((ch=fgetc(fpin))!=EOF){
        if(ch == '#'){
            fprintf(fpout,"Preprocessor DIRECTIVE: #");
            j=0;
            while((ch = fgetc(fpin))!=EOF && isalpha(ch)){
                buffer[j++]=ch;
            }
            buffer[j]='\0';
            fprintf(fpout,"%s\n",buffer);
            j=0;
            continue;
        }
        else if(isalnum(ch)){
            buffer[j++]=ch;
        }
        else{
            if(j>0){
                buffer[j]='\0';
                j=0;
                if(isKeyword(buffer)){
                    fprintf(fpout,"Keyword: %s\n",buffer);
                }
                else if(isdigit(buffer[0])){
                    fprintf(fpout,"Number: %s\n",buffer);
                }
                else{
                    fprintf(fpout,"Identifier: %s\n",buffer);
                }
            }
            if (ch == '+' || ch == '-' || ch == '*' || ch == '/' || ch == '=' ||
                ch == '<' || ch == '>') {
                fprintf(fpout, "Operator: %c\n", ch);
            }
            if (ch == ';' || ch == ',' || ch == '(' || ch == ')' ||
                ch == '{' || ch == '}' || ch == '[' || ch == ']') {
                fprintf(fpout, "Seperator: %c\n", ch);
            }
        }
    }
    fclose(fpin);
    fclose(fpout);
    printf("Lexical analysis done");
    return 0;
}