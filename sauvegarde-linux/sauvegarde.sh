#!/bin/bash
# Sauvegarde du dossier /srv/donnees avec rotation sur 7 jours
DATE=$(date +%F_%H%M)
tar -czf /srv/sauvegardes/donnees_$DATE.tar.gz /srv/donnees
find /srv/sauvegardes -name "donnees_*.tar.gz" -mtime +7 -delete
echo "Sauvegarde OK : donnees_$DATE.tar.gz"
