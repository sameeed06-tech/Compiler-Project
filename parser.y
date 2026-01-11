%{
#include <stdio.h>
#include <stdlib.h>

/* Linker functions */
int yylex();
void yyerror(const char *s);
extern int yylineno;
%}

/* Define all tokens returned by scanner.l */
%token CHECK OTHERWISE REPEAT SHOW GET START END GIVE FUNCTION ELSEIF
%token INCREASE DECREASE TYPE CREATE STOP
%token EQ ASSIGN INC_OP DEC_OP PLUS MINUS MULT DIV LT GT
%token LBRACE RBRACE SEMI COMMA LPAR RPAR
%token STRING_LITERAL CHAR_LITERAL NUMBER IDENTIFIER

/* Operator Precedence (Handle Math Logic) */
%left PLUS MINUS
%left MULT DIV
%left LT GT EQ

%%

/* GRAMMAR RULES */

/* The program must start with 'start' and end with 'end' */
Program : START Block END
        ;

Block : LBRACE StatementList RBRACE
      ;

StatementList : Statement StatementList
              | /* empty */
              ;

Statement : VarDecl SEMI
          | Assignment SEMI
          | PrintStmt SEMI
          | IfStmt
          | LoopStmt
          | Block
          ;

/* Variable Declaration: create type IDENTIFIER; */
VarDecl : CREATE TYPE IDENTIFIER
        | TYPE IDENTIFIER
        ;

/* Assignment: x = 10; */
Assignment : IDENTIFIER ASSIGN Expr
           ;

/* Output: show "Hello"; */
PrintStmt : SHOW Expr
          ;

/* If Statement: check(x < 10) { ... } otherwise { ... } */
IfStmt : CHECK LPAR Expr RPAR Block
       | CHECK LPAR Expr RPAR Block OTHERWISE Block
       ;

/* Loop Statement: repeat(x < 10) { ... } */
LoopStmt : REPEAT LPAR Expr RPAR Block
         ;

/* Expressions: Math and Logic */
Expr : Expr PLUS Expr
     | Expr MINUS Expr
     | Expr MULT Expr
     | Expr DIV Expr
     | Expr LT Expr
     | Expr GT Expr
     | Expr EQ Expr
     | LPAR Expr RPAR
     | IDENTIFIER
     | NUMBER
     | STRING_LITERAL
     ;

%%

/* C CODE SECTION */
void yyerror(const char *s) {
    printf("Syntax Error at line %d: %s\n", yylineno, s);
}

int main() {
    printf("Parsing started...\n");
    if (yyparse() == 0) {
        printf("Syntax analysis successful\n");
    }
    return 0;
}