Adatabase : Modèle logique
```
[R1] personne(*idPersonne*, nom, prenom, tel, mail)
[R1] competence(*idCompetence*, libelleComp)
[R2] benevole(*idBenevole*, dateAdhesion, nbReparation, #idPersonne)
[R2] objet(*idObjet*, nomObjet, depotObjet, dateReception, categorieObjet, etatReception, poidsObjet, statutObjet, dateBoutique, prixObjet, #idPersonne)
[R2] vente(*numFacture*, venteAdherent, quantite, totalPrixVente, dateVente, modeReglement, #idPersonne, #idObjet)
[R2] atelier(*libelleAtelier*, dateAtelier, dureeAtelier, nbPlaces, #idBenevole, #idPersonne)
[R2] reparation(*idReparation*, tempsReparation, piecesDetatchees, recyclage, #idObjet)
[R3] attributionReparation(#idReparation, #idBenevole, #idObjet)
[R3] participationAtelier(#libelleAtelier, #idPersonne, presentAtelier)
[R3] possedeCompetence(#idBenevole, #idCompetence)
```