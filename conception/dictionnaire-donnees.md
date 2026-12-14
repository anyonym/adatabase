| Nom | Description | Type | Taille | Contraintes | Remarques |
| --- | --- | --- | --- | --- | --- |
| IdObjet | Numéro de l'objet | Numérique | 8 | Obligatoire | - |
| DepotObjet | Dépôt / Collecte à domicile | Texte | - | Obligatoire | - |
| DonneurObjet | Nom du donneur | Texte | 50 | Obligatoire | - |
| ReceptionDate | Date de réception de l'objet | Date | - | Obligatoire | - | 
| CategorieObjet | Catégorie de l'objet | Texte | 50 | Obligatoire | - |
| EtatReception | Etat de l'objet à réception | Texte | 50 | Obligatoire | - |
| PoidsObjet | Poids de l'objet en kg | Numérique | 5 | Obligatoire | - |
| StatutObjet | Arrivé, Trié, En réparation, Echec Réparation, Mis en rayon, Vendu, HS | ENUM | - | Obligatoire | - |
| ReparePar | ID bénévole qui a réparé l'objet | Numérique | 5 | Obligatoire | - |
| TempsReparation | Temps consacré à la réparation en heures | Numérique | 3 | Obligatoire | - |
| PrixObjet | Prix de vente TTC | Numérique | 8 | Obligatoire | - |
| NumFacture | Numéro de la facture | Numérique | 10 | Obligatoire | - | 
| Client | ID personne | Numérique | 5 | Obligatoire | - |
| VenteAdherent | Si acheteur adhérent | Booléen | - | Obligatoire | false par défaut |
| DateVente | Date de la vente | Date | - | Obligatoire | - |
| PrixVenteTotal | Prix réellement payé | Numérique | 8 | Obligatoire | - |
| ReglementVente | Mode de paiement | Texte | 10 | Obligatoire | - |
| NomPersonne | Nom de la personne bénévole ou client | Texte | 50 | Obligatoire | - |
| PrenomPersonne | Prénom de la personne bénévole ou client | Texte | 50 | Obligatoire | - |
| MailPersonne | Email de la personne bénévole ou client | Texte | 255 | Obligatoire | - |
| TelPersonne | Tel de la personne bénévole ou client | Texte | 10 | Obligatoire | - |				
| DateAdhesion | Date d'adhésion pour les bénévoles | Date | - | Obligatoire | - |	
| CompetenceBenevole | compétences par bénbévole | Texte | 255 | Obligatoire | - |
| NbReparation | Nombre de réparation par bénévole | Numérique | 2 | Obligatoire | - |
| LibelleAtelier | Libellé de l'atelier | Texte | 255 | Obligatoire | - |
| DateAtelier | Date de l'atelier | Date | - | - | - |
| DureeAtelier | Duree de l'atelier | Texte | 10 | Obligatoire | - |
| PlacesAtelier | Nombre de places par atelier | Numérique | - | - | - |
| AnimationAtelier | Nom du bénévole pour l'atelier | Texte | 50 | - | - |
| InscritAtelier | ID de chaque participant | Numérique | 5 | - | - | 
| PresenceAtelier | Si présent à l'atelier | Booléen | - | - | false par défaut |