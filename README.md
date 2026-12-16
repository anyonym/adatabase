# README Adatabase

## Initialiser la base de données

Cloner le contenu du dépôt https://github.com/anyonym/adatabase.git
PUIS
Ouvrir le dossier téléchargé avec un IDE type VSCode 

Lancer **Docker**
PUIS
Dans le terminal de VSCode saisir la commande `docker compose up -d`
*En cas d'erreur : vérifier la configuration prévue dans le fichier docker-compose.yml*

Une fois le serveur correctement configuré avec **PosgreSQL** :
1. fichier de montage **migration_up.sql** : lancer les `Run` progressivement, pour créer les tables
2. fichier de données **seed.sql** : lancer les `Run` progressivement, pour insérer les données dans les tables correspondantes
3. fichier de requêtes **queries.sql** : lancer les `Run` progressivement, et effectuer les requêtes 
4. fichier de démontage **migration_down** : lancer les `Run` progressivement, pour effacer les données et supprimer les tables

## Choix de conception

### Organisation des données
2 tables pour les catégories de personnes :
- personne : regroupe l'ensemble de l'écosystème humain de la Remise. Les donneurs, les acheteurs, les bénévoles et les participants aux ateliers.
- bénévole : regroupe uniquement les personnes qui ont adhéré à la Remise, qui animent les ateliers, réparent les objets et contribuent aux ventes.

Le concept de collecte est modélisé par l'association de la table personne et de la table objet.

Le volume d'activité de la boutique se détermine par l'association de la table objet et de la table vente.

Par souci de traçabilité, et de fiabilisation des données, le dépôt, l'état des objets à réception, les statuts des objets ainsi que les modes de règlement sont définis en ENUM. Liste restreinte, non modifiable par l'utilisateur.

Le traitement des objets HS en pièces détachées ainsi que leur évacuation vers une filière de recyclage sont définis comme paramètres booléen pour chaque objet (false par défaut, à modifier selon le cas).

Pour chaque réparation, le temps de réparation par objet est défini comme paramètre à renseigner. Le volume d'heures nécessaires pour un ou plusieurs objets est donc une donnée de calcul qui facilite l'extraction d'un bilan quantifiable.

### Modèle Entités-Associations
![ALT](./conception/schema-entites-assocations.png)

### Modèle Logique des Traitements
![ALT](./conception/modele-logique.png)

### Arbre des dépendances
![ALT](./conception/arbre-dependances.png)