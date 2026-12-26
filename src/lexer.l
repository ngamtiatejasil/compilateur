%{
#include "parser.tab.h"
#include <string.h>
%}

%option noyywrap yylineno

%%

"Algorithme"        { return ALGORITHME; }
"Algorithmique"     { return ALGORITHME; }
"Fonction"          { return FONCTION; }
"FinFonction"       { return FINFONCTION; }
"Procedure"         { return PROCEDURE; }
"FinProcedure"      { return FINPROCEDURE; }
"Debut"             { return DEBUT; }
"Fin"               { return FIN; }
"Variables"         { return VARIABLES; }
"Retourner"         { return RETOURNER; }
"Ecrire"            { return ECRIRE; }
"Afficher"          { return AFFICHER; }
"Lire"              { return LIRE; }
"Entier"            { return ENTIER; }
"Reel"              { return REEL; }

[a-zA-Z_][a-zA-Z0-9_]*  { yylval.texte = strdup(yytext); return ID; }
[0-9]+"."[0-9]+         { return REEL_CONST; }
[0-9]+                  { return ENTIER_CONST; }
\"[^\"]*\"              { return CHAINE_CONST; }
"<-"                    { return AFFEC; }
"+"                     { return '+'; }
"-"                     { return '-'; }
"*"                     { return '*'; }
"/"                     { return '/'; }
"("                     { return '('; }
")"                     { return ')'; }
","                     { return ','; }
";"                     { return ';'; }
":"                     { return ':'; }
"%"                     { return '%'; }
[ \t\r\n]+              { }
.                       { return yytext[0]; }

%%