%option noyywrap
%option yylineno

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "parser.tab.h"
%}

DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*

%%

"//"[^\n]*              { /* single-line comment */ }
"##"[^\n]*              { /* custom comment */ }
[ \t\r\n]+              { /* ignore whitespace */ }

"int"                   { return KW_INT; }
"real"                  { return KW_REAL; }
"char"                  { return KW_CHAR; }
"string"                { return KW_STRING; }
"asad$"                 { return KW_BOOL; }
"if"                    { return KW_IF; }
"else"                  { return KW_ELSE; }
"while"                 { return KW_WHILE; }
"do"                    { return KW_DO; }
"return"                { return KW_RETURN; }
"print"                 { return KW_PRINT; }
"phir"                  { return KW_PHIR; }
"khatam"                { return KW_KHATAM; }
"ucp#"                  { return KW_UCP; }
"as_loop"               { return KW_AS_LOOP; }
"val_chk"               { return KW_VAL_CHK; }

"yes$"                  { yylval.ival = 1; return INT_LIT; }
"no$"                   { yylval.ival = 0; return INT_LIT; }

{DIGIT}+"."{DIGIT}+     { yylval.rval = atof(yytext); return REAL_LIT; }
{DIGIT}+                { yylval.ival = atoi(yytext); return INT_LIT; }
\"[^\"\n]*\"            { yylval.sval = strdup(yytext); return STR_LIT; }
\'[^\'\n]\'             { yylval.sval = strdup(yytext); return CHAR_LIT; }

"<<"                    { return LSHIFT; }
"@="                    { return POW; }
"="                     { return ASSIGN; }
"<"                     { return LT; }
"+"                     { return PLUS; }
"*"                     { return MUL; }

"{"                     { return LBRACE; }
"}"                     { return RBRACE; }
"("                     { return LPAREN; }
")"                     { return RPAREN; }
";"                     { return SEMI; }
","                     { return COMMA; }

{ID}                    { yylval.sval = strdup(yytext); return ID; }

.                       { fprintf(stderr, "Lexical error at line %d: unknown token '%s'\n", yylineno, yytext); }

%%
