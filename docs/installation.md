1. Préparer la carte SD

	1. Télécharge **Raspberry Pi Imager** sur ton PC : https://www.raspberrypi.com/software/
	2. Insère la carte SD dans ton PC.
	3. Dans Raspberry Pi Imager :
	   - **Choisir le modèle** : ton Raspberry Pi
	   - **Choisir l'OS** : *Raspberry Pi OS (64-bit)*
	   - **Choisir le stockage** : ta carte SD
	4. Clique sur **Suivant**, puis sur **Modifier les réglages** :
	   - Nom d'hôte, nom d'utilisateur et mot de passe
	   - Configuration Wi-Fi (si besoin)
	   - Activer SSH dans l'onglet *Services*
	5. Lance l'écriture et attends la fin.

2. Démarrer le Raspberry Pi

	1. Insère la carte SD dans le Raspberry Pi.
	2. Branche le câble réseau ou l'alimentation.
	3. Attends environ 2 minutes que le système démarre.

3. Se connecter en SSH

Depuis ton PC :

```bash
ssh ton_utilisateur@ton_nom_d_hote.local
```

Si `.local` ne fonctionne pas, utilise l'adresse IP du Pi.

4. Installer git et récupérer le projet

```bash
sudo apt update
sudo apt install -y git
git clone https://github.com/Raphael-Jeunehomme/poste-collecte.git
cd poste-collecte
```

5. Rendre le script exécutable

```bash
chmod +x scripts/etat_systeme.sh
```

6. Lancer le script

```bash
./scripts/etat_systeme.sh rapports-collecte
```

Le chemin du rapport créé s'affiche à la fin.

7. Vérifier le rapport

```bash
cat rapports-collecte/etat_*.txt
```

Si le rapport s'affiche avec toutes les sections (Identification, Système, Ressources, Réseau, Connectivité, Processus), l'installation est réussie.
