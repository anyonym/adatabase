Adatabase Modèle logique
```
[R1] personne(*idPersonne*, nom, prenom, tel, mail)
[R2] benevole(*idBenevole*, dateAdhesion, nbReparation, competences, #idPersonne)
[R2] objet(*idObjet*, depotObjet, dateReception, categorieObjet, etatReception, poidsObjet, statutObjet, dateBoutique, prixObjet, #idPersonne)
[R2] vente(*numFacture*, venteAdherent, quantite, totalPrixVente, dateVente, modeReglement, #idPersonne, #idObjet)
[R2] atelier(*libelleAtelier*, dateAtelier, dureeAtelier, nbPlaces, #idBenevole, #idPersonne)
[R2] reparation(*idReparation*, reparePar, tempsReparation, piecesDetatchees, recyclage, #idObjet)
[R3] attributionReparation(#idReparation, #idBenevole, #idObjet)
[R3] participationAtelier(#libelleAtelier, #idPersonne, presentAtelier)
```