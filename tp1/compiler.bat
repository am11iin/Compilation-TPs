bison -d syntaxique.y
flex lexical.l
gcc lex.yy.c syntaxique.tab.c -o compilateur -lfl
compilateur < test.txt
