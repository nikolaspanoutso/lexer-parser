%{
#include "parser.tab.h"
%}

%%
"public"          return PUBLIC;
"private"         return PRIVATE;
"class"           return CLASS;
"int"             return INT;
"char"            return CHAR;
"double"          return DOUBLE;
"boolean"         return BOOLEAN;
"String"          return STRING;  /* Αναγνώριση του τύπου String */
"return"          return RETURN;
"true"            return TRUE;
"false"           return FALSE;
"{"               return OPEN_BRACE;
"}"               return CLOSE_BRACE;
"("               return LPAREN;
")"               return RPAREN;
";"               return SEMICOLON;
","               return COMMA;
"="               return ASSIGN;
\'(\\[ntr0\'\"\?\\]|[a-zA-Z0-9])\'  return CHAR_LITERAL;  /* Αναγνώριση char literals */
[a-zA-Z_][a-zA-Z0-9_]*  return IDENTIFIER;  /* Αναγνώριση αναγνωριστικών */
[0-9]+            return INTEGER;  /* Αναγνώριση ακέραιων */
[0-9]+\.[0-9]+d   return DOUBLE_LITERAL;  /* Αναγνώριση double literals */
[ \t\n]+          ;   /* Αγνόησε τα κενά */
.                 return yytext[0];  /* Επιστροφή για οποιοδήποτε άλλο χαρακτήρα */
%%
int yywrap() {
    return 1;
}
