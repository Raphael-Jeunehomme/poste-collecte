#!/bin/bash
# Rapport d'état système horodaté.
# Usage : ./etat_systeme.sh <dossier>

# Vérification de l'argument et du dossier
if [ $# -ne 1 ]; then
    echo "Usage : $0 <dossier>" >&2
    exit 1
fi

DOSSIER="$1"
if [ ! -d "$DOSSIER" ] || [ ! -w "$DOSSIER" ]; then
    echo "Erreur : '$DOSSIER' absent ou non accessible en écriture" >&2
    exit 1
fi

# Nom du fichier horodaté
RAPPORT="$DOSSIER/etat_$(date +%Y%m%d_%H%M%S).txt"

# Écriture du rapport
{
    echo "=== Identification ==="
    echo "Hôte : $(hostname)"
    echo "Utilisateur : $(whoami)"
    echo "Date : $(date)"
    echo "Architecture : $(uname -m)"

    echo "=== Système ==="
    echo "Noyau : $(uname -r)"
    echo "Uptime : $(uptime -p)"

    echo "=== Ressources ==="
    df -h /
    free -h

    echo "=== Réseau ==="
    ip -4 -br addr
    GW=$(ip route | awk '/default/ {print $3; exit}')
    echo "Passerelle : $GW"
    echo "DNS : $(awk '/^nameserver/ {print $2}' /etc/resolv.conf | tr '\n' ' ')"

    echo "=== Connectivité ==="
    ping -c 1 -W 2 "$GW" > /dev/null 2>&1 && echo "Passerelle : OK" || echo "Passerelle : ÉCHEC"
    ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1 && echo "Internet : OK" || echo "Internet : ÉCHEC"
    getent hosts example.com > /dev/null 2>&1 && echo "DNS : OK" || echo "DNS : ÉCHEC"

    echo "=== Top 5 processus (mémoire) ==="
    ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6
} > "$RAPPORT"

echo "Rapport créé : $RAPPORT"
exit 0
