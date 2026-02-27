%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);
%}

%token DECLARATION CODE INT FLOT PRINT IF DO END
%token ID NUMBER STRING
%token LE GT
%token PLUS MINUS MUL DIV
%token LBRACE RBRACE LPAREN RPAREN SEMICOLON COMMA COLON

%%

programme:
    declaration_part code_part END SEMICOLON
    {
        printf("\nProgramme syntaxiquement correct !\n");
    }
;

declaration_part:
    DECLARATION COLON LBRACE liste_decl RBRACE
;

liste_decl:
      liste_decl decl
    | decl
;

decl:
    type liste_id SEMICOLON
;

type:
      INT
    | FLOT
;

liste_id:
      liste_id COMMA ID
    | ID
;

code_part:
    CODE COLON LBRACE liste_instr RBRACE
;

liste_instr:
      liste_instr instr
    | instr
;

instr:
      PRINT LPAREN STRING RPAREN
    | IF LPAREN condition RPAREN DO LBRACE liste_instr RBRACE
    | ID LE expression SEMICOLON
;

condition:
    ID GT NUMBER
;

expression:
      expression PLUS term
    | expression MINUS term
    | term
;

term:
      term MUL factor
    | term DIV factor
    | factor
;

factor:
      ID
    | NUMBER
;

%%

void yyerror(const char *s) {
    printf("Erreur syntaxique: %s\n", s);
}

int main() {
    return yyparse();
}