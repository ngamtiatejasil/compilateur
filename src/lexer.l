%{
#include "symbol_table.h"
#include <string.h>
#include <stdio.h>
#include <stdlib.h>
int erreur_lexicale = 0;
#ifdef AFFICHER_TOKENS
#define AFFICHER(type) printf("%s : %s\n", type, yytext)
#else
#define AFFICHER(type) ((void)0)
#endif
%}

%option noyywrap yylineno

%%

"Algorithme"        { AFFICHER("Mot cle");      return ALGORITHME; }
"Algorithmique"     { AFFICHER("Mot cle");      return ALGORITHME; }
"Fonction"          { AFFICHER("Mot cle");      return FONCTION; }
"FinFonction"       { AFFICHER("Mot cle");      return FINFONCTION; }
"Procedure"         { AFFICHER("Mot cle");      return PROCEDURE; }
"FinProcedure"      { AFFICHER("Mot cle");      return FINPROCEDURE; }
"Debut"             { AFFICHER("Mot cle");      return DEBUT; }
"Fin"               { AFFICHER("Mot cle");      return FIN; }
"Variables"         { AFFICHER("Mot cle");      return VARIABLES; }
"Retourner"         { AFFICHER("Mot cle");      return RETOURNER; }
"Ecrire"            { AFFICHER("Mot cle");      return ECRIRE; }
"Afficher"          { AFFICHER("Mot cle");      return AFFICHER; }
"Lire"              { AFFICHER("Mot cle");      return LIRE; }
"Entier"            { AFFICHER("Mot cle");      return ENTIER; }
"Reel"              { AFFICHER("Mot cle");      return REEL; }

[a-zA-Z_][a-zA-Z0-9_]*  { AFFICHER("ID");               yylval.texte = strdup(yytext); return ID; }
[0-9]+"."[0-9]+         { AFFICHER("Const_Numeriq");    return REEL_CONST; }
[0-9]+                  { AFFICHER("Const_Numeriq");    return ENTIER_CONST; }
\"[^\"]*\"              { AFFICHER("ID");               return CHAINE_CONST; }
"<-"                    { AFFICHER("Operateur");        return AFFEC; }
"+"                     { AFFICHER("Operateur");        return '+'; }
"-"                     { AFFICHER("Operateur");        return '-'; }
"*"                     { AFFICHER("Operateur");        return '*'; }
"/"                     { AFFICHER("Operateur");        return '/'; }
"("                     { AFFICHER("Separateur");       return '('; }
")"                     { AFFICHER("Separateur");       return ')'; }
","                     { AFFICHER("Separateur");       return ','; }
";"                     { AFFICHER("Separateur");       return ';'; }
":"                     { AFFICHER("Separateur");       return ':'; }
"%"                     { AFFICHER("Operateur");        return '%'; }
[ \t\r\n]+              { }
[0-9]+[a-zA-Z_][a-zA-Z0-9_]*    {   
                                    fprintf(stderr, "Analyse semantique: OK \nAnalyse syntaxique: OK \nAnalyse lexicale: Echec\n ");
                                    fprintf(stderr, "Ligne %d : caractere '%s' invalide \n", yylineno, yytext);
                                    erreur_lexicale = 1; 
                                    return ID;
                                }
.                       { 
                            fprintf(stderr, "Analyse semantique: OK \nAnalyse syntaxique: OK \nAnalyse lexicale: Echec\n");
                            fprintf(stderr, "Ligne %d : caractere '%s' invalide \n", yylineno, yytext);
                            erreur_lexicale = 1;
                        }

%%
#ifdef LEXER_TEST
YYSTYPE yylval;

int main(int argc, char **argv){
    if(argc > 1){
        yyin = fopen(argv[1], "r");
        if(!yyin){
            perror("probleme d'ouverture");
            return 1;
        }
    }
    while(yylex() != 0){
    }
    if(yyin != stdin){
        fclose(yyin);
    }
    return 0;
}
#endif