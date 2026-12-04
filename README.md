# Lab mini-entreprise : Active Directory + Linux + sauvegarde

Petit lab d'infrastructure monté sous VirtualBox pour simuler le système d'information d'une mini-entreprise. Projet personnel réalisé pour apprendre et pratiquer l'administration systèmes (Windows Server, Debian, réseau, sauvegarde).

## Architecture

Deux machines virtuelles sur un réseau interne privé "labnet" (192.168.10.0/24) :

| VM | Système | Nom | IP | Rôle |
|---|---|---|---|---|
| SRV-AD01 | Windows Server 2022 | lab.local | 192.168.10.10 | Contrôleur de domaine (AD DS) |
| SRV-LINUX01 | Debian 13 | srv-linux01 | 192.168.10.20 | Serveur Linux, sauvegardes |

## Ce qui a été réalisé

### Windows Server (Active Directory)
- Installation d'Active Directory et création du domaine lab.local
- Unités d'organisation (OU) et comptes utilisateurs
- Dossiers partagés avec droits d'accès
- Stratégie de groupe (GPO) et politique de mots de passe

### Debian (Linux)
- Installation de Debian en VM, adressage IP statique sur labnet
- Test de connectivité (ping) vers le contrôleur de domaine
- Accès à distance par SSH
- Sauvegarde automatisée : script sauvegarde.sh (tar.gz, rotation : suppression des archives de plus de 7 jours), planifié avec cron tous les jours à 2h00
- Test de restauration : suppression de fichiers puis restauration depuis l'archive, contenu vérifié

## Script de sauvegarde

Voir sauvegarde.sh dans ce dépôt. Il archive /srv/donnees dans /srv/sauvegardes et supprime les archives de plus de 7 jours.

Planification cron :

    0 2 * * * /usr/local/bin/sauvegarde.sh

## Limites et pistes d'amélioration
- Sauvegarde testée sur un petit dossier de test uniquement
- La GPO n'a pas encore été testée sur un poste client
- À venir : joindre un poste client Windows au domaine, copier les sauvegardes vers un second emplacement

## Captures

### Active Directory : OU et utilisateurs
![OU Compta](captures/01-ad-compta.png)
![OU IT](captures/02-ad-it.png)
![OU RH](captures/03-ad-rh.png)

### GPO et politique de mot de passe
![GPO](captures/04-gpo.png)

### Création des utilisateurs par script
![Script AD](captures/05-script-ad.png)

### Réseau : ping Debian vers le contrôleur de domaine
![Ping](captures/06-ping.png)

### Sauvegarde automatisée (cron) et test de restauration
![Cron](captures/07-cron.png)
![Restauration](captures/08-restauration.png)
