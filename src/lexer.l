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

"Algorithme"        { AFFICHER("algorithme");    return ALGORITHME; }
"Algorithmique"     { AFFICHER("algorithme");    return ALGORITHME; }
"Fonction"          { AFFICHER("Fonction");      return FONCTION; }
"FinFonction"       { AFFICHER("FinFonction");   return FINFONCTION; }
"Procedure"         { AFFICHER("Procedure");     return PROCEDURE; }
"FinProcedure"      { AFFICHER("FinProcedure");  return FINPROCEDURE; }
"Debut"             { AFFICHER("Debut");         return DEBUT; }
"Fin"               { AFFICHER("Fin");           return FIN; }
"Variables"         { AFFICHER("Variable");      return VARIABLES; }
"Retourner"         { AFFICHER("Retourne");      return RETOURNER; }
"Ecrire"            { AFFICHER("Ecrire");        return ECRIRE; }
"Afficher"          { AFFICHER("Affiche");       return AFFICHER; }
"Lire"              { AFFICHER("Lire");          return LIRE; }
"Entier"            { AFFICHER("Type");          return ENTIER; }
"Reel"              { AFFICHER("Type");          return REEL; }

[a-zA-Z_][a-zA-Z0-9_]*  { AFFICHER("ID");        yylval.texte = strdup(yytext); return ID; }
[0-9]+"."[0-9]+         { AFFICHER("Reel");      return REEL_CONST; }
[0-9]+                  { AFFICHER("Entier");    return ENTIER_CONST; }
\"[^\"]*\"              { AFFICHER("ID");        return CHAINE_CONST; }
"<-"                    { AFFICHER("Affec");     return AFFEC; }
"+"                     { AFFICHER("Add");       return '+'; }
"-"                     { AFFICHER("Sous");      return '-'; }
"*"                     { AFFICHER("Mult");      return '*'; }
"/"                     { AFFICHER("Div");       return '/'; }
"("                     { AFFICHER("Par_Ouv");   return '('; }
")"                     { AFFICHER("Par_Ouv");   return ')'; }
","                     { AFFICHER("Virgule");   return ','; }
";"                     { AFFICHER("Pt_virg");   return ';'; }
":"                     { AFFICHER("Deux_pt");   return ':'; }
"%"                     { AFFICHER("Modulo");    return '%'; }
[ \t\r\n]+              { }
[0-9]+[a-zA-Z_][a-zA-Z0-9_]*    {   
                                    fprintf(stderr, "Analyse semantique: OK \n Analyse syntaxique: OK \nAnalyse lexicale: Echec\n ");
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