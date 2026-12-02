#!/bin/bash
# Rapport d'état système horodaté.
# Le dossier de rapports est calculé à partir de l'emplacement du script :
# le script est dans scripts/, et rapports-collecte/ est à la racine du projet.
# Usage : ./scripts/etat_systeme.sh   (ou ./etat_systeme.sh depuis scripts/)

# Dossier où se trouve le script (scripts/), chemin absolu
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Crée le dossier de rapports s'il n'existe pas, puis récupère son chemin absolu
mkdir -p "$SCRIPT_DIR/../rapports-collecte"
DOSSIER="$(cd "$SCRIPT_DIR/../rapports-collecte" && pwd)"

# Vérifie que le dossier existe et est accessible en écriture
if [ -z "$DOSSIER" ] || [ ! -d "$DOSSIER" ] || [ ! -w "$DOSSIER" ]; then
    echo "Erreur : dossier de rapports absent ou non accessible en écriture" >&2
    exit 1
fi

RAPPORT="$DOSSIER/etat_$(date +%Y%m%d_%H%M%S).txt"
GW=$(ip route | awk '/default/ {print $3; exit}')

{
    # Identification
    echo "== Identification =="
    echo "Hôte : $(hostname)"
    echo "Utilisateur : $(whoami)"
    echo "Date : $(date)"
    echo "Architecture : $(uname -m)"

    # Système
    echo "== Système =="
    echo "Noyau : $(uname -r)"
    echo "Uptime : $(uptime -p)"

    # Ressources
    echo "== Ressources =="
    df -h /
    free -h

    # Réseau
    echo "== Réseau =="
    ip -4 -br addr
    echo "Passerelle : $GW"
    echo "DNS : $(awk '/^nameserver/ {print $2}' /etc/resolv.conf | tr '\n' ' ')"

    # Connectivité
    echo "== Connectivité =="
    ping -c 1 -W 2 "$GW" >/dev/null 2>&1 && echo "Passerelle : OK" || echo "Passerelle : ÉCHEC"
    ping -c 1 -W 2 8.8.8.8 >/dev/null 2>&1 && echo "Internet : OK" || echo "Internet : ÉCHEC"
    getent hosts example.com >/dev/null 2>&1 && echo "DNS : OK" || echo "DNS : ÉCHEC"

    # Top 5 processus (mémoire)
    echo "== Processus (top 5 mémoire) =="
    ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6
} > "$RAPPORT"

echo "Rapport créé : $RAPPORT"
exit 0
