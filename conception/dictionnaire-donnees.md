| Nom | Description | Type | Taille | Contraintes | Remarques |
| --- | --- | --- | --- | --- | --- |
| idObjet | Numéro de l'objet | Numérique | 8 | Obligatoire | - |
| nomObjet | Nom de l'objet | Texte | 50 | Obligatoire | - |
| depotObjet | Dépôt / Collecte à domicile | Texte | - | Obligatoire | - |
| dateReception | Date de réception de l'objet | Date | - | Obligatoire | - | 
| categorieObjet | Catégorie de l'objet | Texte | 50 | Obligatoire | - |
| etatReception | Etat de l'objet à réception | Texte | 50 | Obligatoire | - |
| poidsObjet | Poids de l'objet en kg | Numérique | 5 | Obligatoire | - |
| StatutObjet | Arrivé, Trié, En réparation, Echec Réparation, Mis en rayon, Vendu, HS | ENUM | - | Obligatoire | - |
| dateBoutique | Date de mise en rayon de l'objet | Date | - | Obligatoire | objet à retirer de la vente si invendu à +6 mois | 
| prixObjet | Prix de vente TTC | Numérique | 8 | - | - |
| donneurObjet | idPersonne | Numérique | 5 | Obligatoire | - |
| numFacture | Numéro de la facture | Numérique | 10 | Obligatoire | - | 
| client | idPersonne | Numérique | 5 | Obligatoire | - |
| venteAdherent | Si acheteur adhérent | Booléen | - | Obligatoire | false par défaut |
| produit | idObjet | Numérique | 5 | Obligatoire | - |
| quantite | quantité par objet vendu | Numérique | 5 | Obligatoire | - |
| totalPrixVente | Prix réellement payé | Numérique | 8 | Obligatoire | - |
| dateVente | Date de la vente | Date | - | Obligatoire | - |
| modeReglement | Mode de paiement | Texte | 10 | Obligatoire | - |
| nom | Nom de la personne (donneur, bénévole ou client) | Texte | 50 | Obligatoire | - |
| prenom | Prénom de la personne bénévole ou client | Texte | 50 | Obligatoire | - |
| mail | Email de la personne bénévole ou client | Texte | 255 | Obligatoire | - |
| tel | Tel de la personne bénévole ou client | Texte | 10 | Obligatoire | - |
| idBenevole | - | Numerique | 5 | obligatoire | - |				
| dateAdhesion | Date d'adhésion pour les bénévoles | Date | - | Obligatoire | - |	
| nbReparation | Nombre de réparation par bénévole | Numérique | 2 | Obligatoire | - |
| libelleAtelier | Libellé de l'atelier | Texte | 255 | Obligatoire | - |
| dateAtelier | Date de l'atelier | Date | - | - | - |
| dureeAtelier | Duree de l'atelier en min | Numérique | 3 | Obligatoire | - |
| nbPlaces | Nombre de places par atelier | Numérique | 2 | - | - |
| animationAtelier | idBenevole pour l'atelier | Texte | 50 | - | - |
| inscritAtelier | idPersonne | Numérique | 5 | - | - | 
| presentAtelier | Si présent à l'atelier | Booléen | - | - | false par défaut |
| idReparation | - | Numerique | 5 | obligatoire | - |				
| tempsReparation | Temps consacré à la réparation en heures | Numérique | 3 | Obligatoire | - |
| piecesDetachees | Si objet HS démonté pour pièces | Booléen | - | - | false par défaut |
| recylage | Si objet HS mis au recyclage | Booléen | - | - | false par défaut |
