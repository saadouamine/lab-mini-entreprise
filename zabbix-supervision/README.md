# Lab de supervision Zabbix (Debian 13)

## Objectif
Installer et déployer une solution de supervision complète (serveur, agent, base de données, interface web) sur une machine virtuelle, comme en environnement professionnel.

## Architecture
- VirtualBox sur PC personnel
- VM srv-linux01 : Debian 13 (trixie), 2 Go RAM
- Réseau NAT + redirection de ports (8080 → 80, 2222 → 22)
- MariaDB (base de données)
- Zabbix 7.0 LTS : serveur, agent, frontend Apache/PHP

## Étapes réalisées
1. Ajout du dépôt officiel Zabbix 7.0 pour Debian 13
2. Installation des paquets zabbix-server-mysql, zabbix-frontend-php, zabbix-apache-conf, zabbix-sql-scripts, zabbix-agent et MariaDB
3. Création de la base zabbix et de son utilisateur dédié, import du schéma initial (204 tables)
4. Configuration du serveur (connexion base dans zabbix_server.conf)
5. Démarrage et activation des services zabbix-server, zabbix-agent et apache2
6. Redirection de ports VirtualBox pour accéder à l'interface web depuis le PC hôte
7. Assistant d'installation web, première connexion et sécurisation du compte admin

## Résultat
Le serveur se supervise lui-même : CPU, mémoire, services, disponibilité. 128 éléments actifs collectés.

## Captures d'écran
![Tableau de bord Zabbix](../captures/zabbix-dashboard.png)

## Prochaines étapes
- Superviser une deuxième machine
- Configurer des alertes
