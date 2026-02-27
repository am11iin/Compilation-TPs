%{
    #include <stdio.h>
    #include "syntaxique.tab.h"

    int nb_ligne = 1;
    int err = 0;
%}

lettre    [a-zA-Z]
chiffre   [0-9]
IDF       {lettre}({lettre}|{chiffre}|_)*
CST_INT   {chiffre}+
CST_REEL  {chiffre}+"."{chiffre}+
CHAINE    \"[^\"]*\"

%%

"Declaration"  { return MC_DECLARATION; }
"Code"         { return MC_CODE; }
"END"          { return MC_END; }
"IF"           { return MC_IF; }
"Do"           { return MC_DO; }
"print"        { return MC_PRINT; }
"int"          { return TYPE_INT; }
"flot"         { return TYPE_FLOT; }

{CHAINE}       { return CHAINE; }
{CST_REEL}     { return CST_REEL; }
{CST_INT}      { return CST_INT; }
{IDF}          { return IDF; }

"<="           { return OP_AFF; }
">"            { return OP_COMP_SUP; }
"<"            { return OP_COMP_INF; }
">="           { return OP_COMP_SUP_EQ; }
"=="           { return OP_EQUAL; }
"!="           { return OP_DIFF; }
"+"            { return OP_ADD; }
"-"            { return OP_SUB; }
"*"            { return OP_MUL; }
"/"            { return OP_DIV; }

"{"            { return ACCOLADE_OUV; }
"}"            { return ACCOLADE_FER; }
"("            { return PARENTHESE_OUV; }
")"            { return PARENTHESE_FER; }
";"            { return PVG; }
","            { return VIRGULE; }
":"            { return DEUX_POINTS; }

[ \t]          { ; }
\n             { nb_ligne++; }
.              { fprintf(stderr, "Erreur lexicale a la ligne %d\n", nb_ligne); err++; }

%%

int yywrap() {
    return 1;
}
