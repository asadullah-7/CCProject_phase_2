%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex(void);
extern int yylineno;
void yyerror(const char *s);
%}

%union {
    int ival;
    double rval;
    char *sval;
}

/* Keywords (16 total) */
%token KW_INT KW_REAL KW_CHAR KW_STRING KW_BOOL
%token KW_IF KW_ELSE KW_WHILE KW_DO KW_RETURN KW_PRINT
%token KW_PHIR KW_KHATAM KW_UCP KW_AS_LOOP KW_VAL_CHK

/* Literals & Identifiers */
%token <ival> INT_LIT
%token <rval> REAL_LIT
%token <sval> STR_LIT CHAR_LIT ID

/* Operators & Punctuation */
%token ASSIGN LT PLUS LSHIFT MUL POW
%token LBRACE RBRACE LPAREN RPAREN SEMI COMMA

%%

program:
    /* Day 2 Step 1 skeleton */
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax error at line %d: %s\n", yylineno, s);
}
