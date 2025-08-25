%{
#include <stdio.h>
#include <stdlib.h>

extern FILE *yyin;
void yyerror(const char *s);
int yylex(void);
%}

%token CLASS PUBLIC PRIVATE IDENTIFIER OPEN_BRACE CLOSE_BRACE INT CHAR DOUBLE BOOLEAN STRING NEW RETURN VOID IF ELSE WHILE DO FOR SWITCH CASE DEFAULT BREAK TRUE FALSE SEMICOLON COMMA LPAREN RPAREN ASSIGN EQUAL
%token NUMBER DOUBLE_LITERAL CHAR_LITERAL INTEGER

%%

program:
    class_declaration_list
;

class_declaration_list:
    class_declaration
  | class_declaration_list class_declaration
;

class_declaration:
    PUBLIC CLASS IDENTIFIER OPEN_BRACE class_body CLOSE_BRACE { printf("Class Declaration detected\n"); }
  | PRIVATE CLASS IDENTIFIER OPEN_BRACE class_body CLOSE_BRACE { printf("Class Declaration detected\n"); }
;

class_body:
    class_element_list
  | class_declaration_list /* Επιτρέπει εμφωλευμένες κλάσεις */
  | /* empty */
;


class_element_list:
    class_element
  | class_element_list class_element
;

class_element:
    variable_declaration SEMICOLON
  | method_declaration
;

variable_declaration:
    PUBLIC type_specifier IDENTIFIER ASSIGN expression { printf("Variable Declaration with Assignment detected\n"); }
  | PRIVATE type_specifier IDENTIFIER ASSIGN expression { printf("Variable Declaration with Assignment detected\n"); }
  | type_specifier IDENTIFIER ASSIGN expression { printf("Variable Declaration with Assignment detected\n"); }
  | PUBLIC type_specifier IDENTIFIER { printf("Variable Declaration detected\n"); }
  | PRIVATE type_specifier IDENTIFIER { printf("Variable Declaration detected\n"); }
  | type_specifier IDENTIFIER { printf("Variable Declaration detected\n"); }
;

/* Κανόνας για την ανάθεση με εκτύπωση */
assignment:
    IDENTIFIER ASSIGN expression SEMICOLON { printf("Assignment detected\n"); }
;

method_declaration:
    PUBLIC type_specifier IDENTIFIER LPAREN parameter_list RPAREN OPEN_BRACE method_body CLOSE_BRACE
  | PRIVATE type_specifier IDENTIFIER LPAREN parameter_list RPAREN OPEN_BRACE method_body CLOSE_BRACE
;

parameter_list:
    parameter
  | parameter_list COMMA parameter
  | /* empty */
;

parameter:
    type_specifier IDENTIFIER
;

method_body:
    statement_list
  | /* empty */
;

statement_list:
    statement
  | statement_list statement
;

statement:
    RETURN expression SEMICOLON
  | assignment
  | expression SEMICOLON
;

expression:
    IDENTIFIER
  | NUMBER
  | DOUBLE_LITERAL  /* Προσθέσαμε τη σωστή διαχείριση των τιμών κινητής υποδιαστολής */
  | CHAR_LITERAL
  | TRUE
  | FALSE
  | INTEGER
;

type_specifier:
    INT
  | CHAR
  | DOUBLE
  | BOOLEAN
;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Σφάλμα: %s\n", s);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror(argv[1]);
            return 1;
        }
    }

    if (yyparse() == 0) {
        printf("Το πρόγραμμα είναι συντακτικά σωστό.\n");
    } else {
        printf("Συντακτικό σφάλμα στο πρόγραμμα.\n");
    }

    return 0;
}
