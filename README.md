# README Adatabase

## Initialiser la base de données

=> Doit répondre à la question : comment initialiser la base en trois commandes

## Choix de conception

### Organisation des données
2 tables pour les catégories de personnes :
- personne : regroupe l'ensemble de l'écosystème humain de la Remise. Les donneurs, les acheteurs, les bénévoles et les participants aux ateliers.
- bénévole : regroupe uniquement les personnes qui ont adhéré à la Remise, qui animent les ateliers, réparent les objets et contribuent aux ventes.

Les compétences sont elles-mêmes regroupées dans une table, car chaque bénévole peut disposer et développer de 0 à plusieurs compétences.

Le concept de collecte est modélisé par l'association de la table personne et de la table objet.

Le volume d'activité de la boutique se détermine par l'association de la table objet et de la table vente.

Par souci de traçabilité, l'état et les statuts des objets sont définis en ENUM. Liste restreinte, non modifiable par l'utilisateur.

Le traitement des objets HS en pièces détachées ainsi que leur évacuation vers une filière de recyclage sont définis comme paramètres booléen pour chaque objet (false par défaut, à modifier selon le cas).

Pour chaque réparation, le temps de réparation par objet est défini comme paramètre à renseigner. Le volume d'heures nécessaires pour un ou plusieurs objets est donc une donnée de calcul qui facilite l'extraction d'un bilan quantifiable.

### Modèle Entités-Associations
![ALT](./conception/schema-entites-assocations.png)

### Modèle Logique des Traitements
![ALT](./conception/modele-logique.png)

### Arbre des dépendances
![ALT](./conception/arbre-dependances.png)