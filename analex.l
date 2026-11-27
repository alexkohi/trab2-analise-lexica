%{
#include <stdio.h>
#include "tokens.h"
#include "tabsimb.h"
int linha = 1;
%}
dig [0-9]
letra [a-zA-Z_]

%%
"int"       { return INT; }
"float"     { return FLOAT_TYPE; }
"char"      { return CHAR_TYPE; }
"void"      { return VOID_TYPE; }
"if"        { return IF; }
"else"      { return ELSE;}
"for"       { return FOR; }
"while"     { return WHILE; }
"return"     { return RETURN; }

">="        { return GE; }
"<="        { return LE; }
"=="        { return EQ; }
"AND"|"&&"  { return AND; }
"OR"|"||"   { return OR; }
"NOT"|"!"   { return NOT; }

">"         { return '>'; }
"<"         { return '<'; }
"+"         { return '+'; }
"-"         { return '-'; }
"*"         { return '*'; }
"/"         { return '/'; }
"="         { return '='; }
";"         { return ';'; }
","         { return ','; }
"("         { return '('; }
")"         { return ')'; }
"{"         { return '{'; }
"}"         { return '}'; }
"["         { return '['; }
"]"         { return ']'; }

{dig}+"."{dig}+     { return REAL; }
{dig}+              { return NUM; }
\"[^\"\n]*\"        { return STRING; }

{letra}({letra}|{dig})*  { insere(yytext);
                           return ID; }  

[ \t\r]+    { /* Ignora espaços em branco e tabulações */ }
\n          { linha++; }
.           { printf("erro lexico na linha %d - %s\n", linha, yytext); }

%%
#ifndef yywrap
int yywrap() { return 1; }
#endif

void main(int argc, char **argv) {
    int token, i=1; 
    
    if (argc < 2) {
        printf("Uso: ./analex <arquivo.c>\n");
        return;
    }

    yyin = fopen(argv[1], "r");
    if (!yyin) {
        printf("Erro ao abrir o arquivo %s\n", argv[1]);
        return;
    }

    token = yylex();
    while(token) {
        printf("%d) %d %s\n", i++, token, yytext);
        token = yylex();
    }
    imprime();
    
    fclose(yyin);
}