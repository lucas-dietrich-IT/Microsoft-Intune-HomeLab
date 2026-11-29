#!/usr/bin/env bash
#
# system-health-check.sh
# Vérifie l'état d'une machine Linux (Ubuntu/Debian) : disque, mémoire,
# mises à jour en attente, utilisateurs connectés et connexions SSH échouées.
#
# Utilisation : sudo ./system-health-check.sh
# (sudo est nécessaire pour lire les journaux de connexion)

DISK_LIMIT=80   # alerte si un disque est rempli à plus de 80 %

title() { echo; echo "=== $1 ==="; }

echo "Rapport de santé : $(hostname) - $(date '+%Y-%m-%d %H:%M')"

title "Système"
echo "OS        : $(grep PRETTY_NAME /etc/os-release | cut -d '"' -f2)"
echo "Allumé    : $(uptime -p)"
echo "Charge    : $(cut -d ' ' -f1-3 /proc/loadavg)"

title "Mémoire"
free -h | awk 'NR==1 || /^Mem/'

title "Disques"
df -h --output=target,size,used,pcent -x tmpfs -x devtmpfs | while read -r mount size used pct; do
    echo "$mount $size $used $pct"
    usage=${pct%\%}
    if [[ "$usage" =~ ^[0-9]+$ ]] && (( usage > DISK_LIMIT )); then
        echo "  ⚠️  ALERTE : $mount est rempli à $pct"
    fi
done

title "Mises à jour en attente"
if command -v apt >/dev/null; then
    count=$(apt list --upgradable 2>/dev/null | grep -c upgradable)
    echo "$count paquet(s) à mettre à jour"
else
    echo "apt non disponible sur cette machine"
fi

title "Utilisateurs connectés"
users_on=$(who)
echo "${users_on:-Aucun}"

title "Connexions SSH échouées (24 dernières heures)"
if [[ $EUID -ne 0 ]]; then
    echo "Lance le script avec sudo pour voir cette partie."
else
    failed=$(journalctl -u ssh -u sshd --since "24 hours ago" 2>/dev/null | grep "Failed password")
    if [[ -z "$failed" ]]; then
        echo "Aucune tentative échouée."
    else
        echo "$(echo "$failed" | wc -l) tentative(s) échouée(s). Adresses IP les plus actives :"
        echo "$failed" | grep -oE 'from [0-9.]+' | awk '{print $2}' | sort | uniq -c | sort -rn | head -5
    fi
fi

echo
echo "Fin du rapport."
