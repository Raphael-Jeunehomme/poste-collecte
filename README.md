Le projet Poste-Collecte a pour but de collecter toutes les informations les plus importantes sur n’importe quelle machine Linux.
```
poste-collecte/
├── README.md
├── .gitignore
├── scripts/
│   └── etat_systeme.sh
├── docs/
│   ├── installation.md
│   └── reseau.md
└── rapports-collecte/
```

Pour installer Poste-Collecte sur votre machine, il suffit de cloner le dépôt à l’aide de cette commande (instructions détaillées dans docs/installation.md) :

git clone https://github.com/Raphael-Jeunehomme/poste-collecte.git

puis executer le ./etat_systeme.sh

Vous trouverez dans rapports-collecte votre fichier rapport qui vous donne c'est informations:
```
Identification: 	nom d'hôte, utilisateur, date, architecture
Système	version:	du noyau, temps de fonctionnement
Ressources:		espace disque, mémoire disponible
Réseau:			adresses IP, passerelle, serveurs DNS
Connectivité:		résultat des tests : passerelle, internet, DNS
Processus:		les 5 processus les plus consommateurs de mémoire
```
