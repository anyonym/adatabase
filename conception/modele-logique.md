Adatabase Modèle logique
```
[R1] personne(*idPersonne*, nom, prenom, tel, mail)
[R2] benevole(*idBenevole*, dateAdhesion, nbReparation, competences, #idPersonne)
[R2] objet(*idObjet*, depotObjet, dateReception, categorieObjet, etatReception, poidsObjet, statutObjet, prixObjet, #idPersonne)
[R2] vente(*numFacture*, venteAdherent, quantite, totalPrixVente, dateVente, modeReglement, #idPersonne, #idObjet)
[R2] atelier(*libelleAtelier*, dateAtelier, dureeAtelier, nbPlaces, #idBenevole, #idPersonne)
[R2] reparation(*idReparation*, reparePar, tempsReparation, piecesDetatchees, recyclage, #idObjet)
[R3] attributionReparation(#idReparation, #idBenevole, #idObjet)
[R3] participationAtelier(#libelleAtelier, #idPersonne, presentAtelier)
```

Il y a les personnes qui donnent des objets, celles qui achètent, celles qui s'inscrivent aux ateliers et les bénévoles. Est-ce que ce sont quatre groupes distincts, ou peut-on être plusieurs à la fois ? Malika n'y a pas pensé. Décidez, justifiez, et assumez les conséquences sur votre schéma.

J'ai fait le choix de répartir les personnes dans 2 catégories :
- personne : peuvent être les donneurs, les acheteurs, et les participants qui s'inscrivent aux ateliers.
- bénévole : regroupe les personnes qui ont adhéré à la Remise, qui animent les ateliers, réparent les objets et contribuent aux ventes.