%{
#include "parser.tab.h"
%}

LETTER      [a-zA-Z]
DIGIT       [0-9]
IDR         {LETTER}({LETTER}|{DIGIT})*
NUMBER      {DIGIT}+
STRING      \"([^"]*)\"

%%

"Declaration"      { return DECLARATION; }
"Code"             { return CODE; }
"int"              { return INT; }
"flot"             { return FLOT; }
"print"            { return PRINT; }
"IF"               { return IF; }
"Do"               { return DO; }
"END"              { return END; }

"<="               { return LE; }
">"                { return GT; }
"+"                { return PLUS; }
"-"                { return MINUS; }
"*"                { return MUL; }
"/"                { return DIV; }

"{"                { return LBRACE; }
"}"                { return RBRACE; }
"("                { return LPAREN; }
")"                { return RPAREN; }
";"                { return SEMICOLON; }
","                { return COMMA; }
":"                { return COLON; }

{STRING}           { return STRING; }
{NUMBER}           { return NUMBER; }
{IDR}              { return ID; }

[ \t\n]+           ;
.                  { printf("Caractere inconnu: %s\n", yytext); }

%%

int yywrap() { return 1; }