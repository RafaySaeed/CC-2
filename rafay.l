%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "y.tab.h" 

void yyerror(const char *s);
int yylineno = 1; 
%}

%option noyywrap

%%

[ \t\r]+        ; 
[\n]            { yylineno++; } 
"//".* ; 

"ginti"         { return GINTI; }   
"isharia"       { return ISHARIA; } 
"Lafaz"         { return LAFAZ; }   
"agar"          { return AGAR; }    
"warna"         { return WARNA; }   
"jabtak"        { return JABTAK; }  
"Likho"         { return LIKHO; }   
"Parho"         { return PARHO; }   
"Wapas"         { return WAPAS; }   
"Sahi"          { return SAHI; }    
"galat"         { return GALAT; }  
"aur"           { return AUR; }     
"Ya"            { return YA; }     

[a-zA-Z_][a-zA-Z0-9_]* { yylval.sval = strdup(yytext); return ID; } 
[0-9]+          { yylval.ival = atoi(yytext); return NUM; } 
[0-9]+\.[0-9]+  { yylval.fval = atof(yytext); return FLOAT_NUM; } 

"+"             { return PLUS; }    
"-"             { return MINUS; }   
"*"             { return MUL; }     
"="             { return ASSIGN; }  
">"             { return GT; }      
"<"             { return LT; }      
"=="            { return EQ; }      
"!="            { return NEQ; }     

"("             { return LPAREN; }  
")"             { return RPAREN; }  
"{"             { return LBRACE; }  
"}"             { return RBRACE; }  
";"             { return SEMICOLON; } 
","             { return COMMA; }   

.               { printf("Unknown character at line %d: %s\n", yylineno, yytext); }

%%
