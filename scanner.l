/* scanner.l */
%{
#include <stdio.h>
#include <stdlib.h>
#include "parser.tab.h"
%}

%option noyywrap
%option yylineno

%%

[ \t\r]+                ;
"//".* ;
"/*"([^*]|"*"[^/])*"*/" ;

"check"        { return CHECK; }
"otherwise"    { return OTHERWISE; }
"repeat"       { return REPEAT; }
"show"         { return SHOW; }
"get"          { return GET; }
"start"        { return START; }
"end"          { return END; }
"give"         { return GIVE; }
"function"     { return FUNCTION; }
"else if"      { return ELSEIF; }
"increase"     { return INCREASE; }
"decrease"     { return DECREASE; }
"type"         { return TYPE; }
"create"       { return CREATE; }
"stop"         { return STOP; }

"=="           { return EQ; }
"="            { return ASSIGN; }
"++"           { return INC_OP; }
"--"           { return DEC_OP; }
"+"            { return PLUS; }
"-"            { return MINUS; }
"*"            { return MULT; }
"/"            { return DIV; }
"<"            { return LT; }
">"            { return GT; }

"{"            { return LBRACE; }
"}"            { return RBRACE; }
";"            { return SEMI; }
","            { return COMMA; }
"("            { return LPAR; }
")"            { return RPAR; }

\"([^\"\\\n]|\\.)*\"   { return STRING_LITERAL; }
\'([^\'\\\n]|\\.)\'    { return CHAR_LITERAL; }
[0-9]+(\.[0-9]+)?      { return NUMBER; }
[A-Za-z_][A-Za-z0-9_]* { return IDENTIFIER; }

.                      { printf("Unknown character: %s\n", yytext); }

%%