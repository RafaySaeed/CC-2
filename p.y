%{
#include <stdio.h>
#include <stdlib.h>
extern int yylineno;
extern char *yytext;
int yylex();
void yyerror(const char *s);
%}

%union {
    int ival;
    float fval;
    char *sval; }

%token <sval> ID
%token <ival> NUM
%token <fval> FLOAT_NUM

%token GINTI ISHARIA LAFAZ
%token AGAR WARNA JABTAK
%token LIKHO PARHO WAPAS
%token SAHI GALAT AUR YA

%token PLUS MINUS MUL ASSIGN
%token GT LT EQ NEQ
%token LPAREN RPAREN LBRACE RBRACE SEMICOLON COMMA

%left YA
%left AUR
%left EQ NEQ
%left GT LT
%left PLUS MINUS
%left MUL

%start Program

%%

Program:
    StmtList { printf("Syntax analysis successful\n"); } ;

StmtList:
    Stmt StmtList| Stmt;

Stmt:
    Declaration| Assignment| IfStmt| LoopStmt| IoStmt;

Declaration:
    Type ID DeclTail;

DeclTail:
    SEMICOLON| ASSIGN Expr SEMICOLON;

Type:
    GINTI| ISHARIA| LAFAZ;

Assignment:
    ID ASSIGN Expr SEMICOLON;

IfStmt:
    AGAR LPAREN Condition RPAREN LBRACE StmtList RBRACE ElsePart;

ElsePart:
    WARNA LBRACE StmtList RBRACE |   ;

LoopStmt:
    JABTAK LPAREN Condition RPAREN LBRACE StmtList RBRACE;

IoStmt:
    LIKHO LPAREN Expr RPAREN SEMICOLON | PARHO LPAREN ID RPAREN SEMICOLON;

Condition:
    Expr Relop Expr;

Relop:
    GT | LT | EQ | NEQ;

Expr:
    Expr PLUS Term | Expr MINUS Term | Term;

Term:
    Term MUL Factor | Factor;

Factor:
    LPAREN Expr RPAREN | ID | NUM | FLOAT_NUM ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error at Line %d: %s. Found token: '%s'\n", yylineno, s, yytext);
}

int main() {
    yyparse();
    return 0;
}
