'''pour pouvoir compiler il faut:
        L'installation:
- il faut au prealable installer ubuntu wsl dans un navigateur(google).
- ouvrire powerShell ou un terminal en tant qu'administrateur.
- pour l'installation tape la commande: wsl --install -d Ubuntu
- verifier si c'est bien installe: wsl --list --verbose
- mettre a jour s'il y'a un bloquage: wsl --update

        Choisir son editeur
- pour choisir son editeur: sudo update-alternatives --config editor
- en suit choisir le numero de son editeur et valider

        Ouvrir vscode ou son editeur avec l'interface ubuntu
- ouvrir son editeur (vscode)
- clique sur ce bouton en bas a gauche >< (ouvrir une fenetre a distance)
- dans la fenetre qui s'ouvre choisir "connecter wsl"

        Executer ou compiler
- ouvrir le terminal de l'editeur
- pour se connecter a ubuntu tape la commande: wsl

        Pour l'execution d'un programme
- la commande suivante permet de faire un netoyage du fichier Makefile: make clean 
- la commande suivante permet de lancer le fichier Makefile: make 
- la commande suivante permet d'executer l'algorithme: 
            ./compilateur < tests/valides/testV.algo -> pour les algorithmes valides
            ./compilateur < tests/invalides/testI.algo -> pour les algorithmes invalides