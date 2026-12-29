%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern int yylineno;
int yylex(void);
extern int erreur_lexicale;
extern int yyparse();
extern FILE *yyin;

void yyerror(const char *message);

char *noms_routines[50];
int nombres_parametres[50];
int nb_routines = 0;
int erreur_semantique = 0;

static void declarer_routine(const char *nom, int nb_parametres)
{
    noms_routines[nb_routines] = strdup(nom);
    nombres_parametres[nb_routines] = nb_parametres;
    nb_routines++;
}

static void verifier_appel(const char *nom, int nb_arguments)
{

    int i;
    for (i = 0; i < nb_routines; i++) {
        if (strcmp(noms_routines[i], nom) == 0) {
            if (nombres_parametres[i] != nb_arguments) {

                fprintf(stderr, "Analyse lexical: ok \nAnalyse syntaxtique: ok \n");
                fprintf(stderr, "Analyse semantique: Echec \n");

                fprintf(stderr, "Ligne %d : %s attend %d parametre(s), %d recu(s)\n", yylineno, nom, nombres_parametres[i], nb_arguments);
                erreur_semantique = 1;
            }
            return;
        }
    }

    fprintf(stderr, "Ligne %d : Identifiant inconnue : %s\n", yylineno, nom);
    erreur_semantique = 1;
}
%}

%union {
    char *texte;
    int nombre;
}

%token <texte> ID
%token ALGORITHME FONCTION FINFONCTION PROCEDURE FINPROCEDURE
%token DEBUT FIN VARIABLES RETOURNER ECRIRE AFFICHER LIRE
%token ENTIER REEL ENTIER_CONST REEL_CONST CHAINE_CONST AFFEC
%type <texte> routine_id
%type <nombre> parametres liste_parametres arguments liste_arguments

%left '+' '-'
%left '*' '/'

%start programme

%%

programme:
    ALGORITHME ID sous_programmes VARIABLES declarations DEBUT instructions FIN
    {
        free($2);
        puts(erreur_semantique || erreur_lexicale ? "ALGORITHME INVALIDE" : "ALGORITHME VALIDE");
    }
    ;

sous_programmes:
    %empty
    | sous_programmes sous_programme
    ;

sous_programme:
    FONCTION routine_id '(' parametres ')' ':' type
        { declarer_routine($2, $4); free($2); }
      DEBUT instructions FINFONCTION
    | PROCEDURE routine_id '(' parametres ')'
        { declarer_routine($2, $4); free($2); }
      DEBUT instructions FINPROCEDURE
    ;

routine_id:
    ID                 { $$ = $1; }
    | AFFICHER         { $$ = strdup("Afficher"); }
    ;

parametres:
    %empty              { $$ = 0; }
    | liste_parametres  { $$ = $1; }
    ;

liste_parametres:
    ID ':' type                   { free($1); $$ = 1; }
    | liste_parametres ',' ID ':' type
        { free($3); $$ = $1 + 1; }
    ;

declarations:
    %empty
    | declarations ID ':' type ';' { free($2); }
    ;

instructions:
    %empty
    | instructions instruction
    ;

instruction:
    ID AFFEC expression ';'             { free($1); }
    | RETOURNER expression ';'
    | ECRIRE '(' expression ')' ';'
    | LIRE '(' ID ')' ';'               { free($3); }
    | routine_id '(' arguments ')' ';'
        { verifier_appel($1, $3); free($1); }
    ;

arguments:
    %empty             { $$ = 0; }
    | liste_arguments  { $$ = $1; }
    ;

liste_arguments:
    expression                     { $$ = 1; }
    | liste_arguments ',' expression { $$ = $1 + 1; }
    ;

expression:
    expression '+' expression
    | expression '-' expression
    | expression '*' expression
    | expression '/' expression
    | '(' expression ')'
    | routine_id '(' arguments ')'  { verifier_appel($1, $3); free($1); }
    | ID                            { free($1); }
    | ENTIER_CONST
    | REEL_CONST
    | CHAINE_CONST
    ;

type:
    ENTIER
    | REEL
    ;

%%

void yyerror(const char *message)
{
    fprintf(stderr, "Analyse lexical: ok \nAnalyse semantique: ok \nAnalyse syntaxique: Echec \n");
    fprintf(stderr, "Ligne %d : syntaxe : %s\n", yylineno, message);
    fprintf(stderr, "ALGORITME INVALIDE \n ");
}

int main(void)
{
    int resultat = yyparse();

    if(erreur_lexicale){
        printf("Algorithme invalide: erreur lexicale\n");
        return 1;
    }

    return 0;
}
