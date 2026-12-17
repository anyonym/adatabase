-- Active: 1797260771797@@127.0.0.1@5432@adatabase
INSERT INTO personne (nom, prenom, tel, mail)
VALUES
  ('Briand', 'Gregory', '0609321654', 'gregoo@exemple.com'),
  ('Delcourt', 'Marc', '0798746543', 'm.delcourt@exemple.com'),
  ('Roussel', 'Ana', '0665478945', 'anaroussel@exemple.com'),
  ('Delange', 'Arno', '0782649510', 'delarno@exemple.com'),
  ('Martin', 'Jean', '0690123456', 'johnmartin@exemple.com'),
  ('Morel', 'Tony', '0610249685', 'tonymorel@exemple.com'),
  ('Logier', 'Eric', '0685265479', 'leric@exemple.com'),
  ('Michaud', 'Corine', '0689012345', 'corine.67@exemple.com'),
  ('Ben Cheik', 'Karim', '0785643210', 'bck92@exemple.com'),
  ('Belkhir', 'Malika', '0656789012', 'malikab78@exemple.com'),
  ('Dos Santos', 'Miguel', '0651107896', 'miguelportugal@exemple.com'),
  ('Lopes', 'Aurélien', '0678901234', 'aurelopes@exemple.com'),
  ('Adam', 'Kelly', '0667890123', 'adam.kelly@exemple.com'),
  ('Moisan', 'Lydie', '0698223472', 'l.moisan@exemple.com'),
  ('Marchand', 'Adèle', '0612345678', 'madele@exemple.com'),
  ('Kerbret', 'Emma', '0796321478', 'emma.kerbret@exemple.com'),
  ('Chauvel', 'Pauline', '0645859432', 'chowpau@exemple.com'),
  ('Dupont', 'Thibault', '0645678901', 't.dupont@exemple.com'),
  ('Gerkan', 'Ali', '0654325891', 'gerkanali@exemple.com'),
  ('Girard', 'Philippe', '0634567890', 'philippegirard1@exemple.com'),
  ('Cheng', 'Julien', '0794357139', 'j.cheng@exemple.com'),
  ('Ndiaye', 'Maurice', '0623456789', 'ndiayem@exemple.com'),
  ('Doris', 'Camille', '0660319755', 'dodocamille@exemple.com')
RETURNING *;

INSERT INTO competence (libelleComp)
VALUES
  ('couture'),
  ('électricité'),
  ('informatique'),
  ('mécanique'),
  ('menuiserie'),
  ('vente')
RETURNING *;

INSERT INTO benevole (idPersonne, dateAdhesion, nbReparation)
VALUES
  (1, '2024-02-19', 35),
  (2,'2025-09-12', 16),
  (3, '2024-02-19', 12),
  (4, '2026-01-27', 4),
  (5, '2025-02-24', 11),
  (6, '2024-09-29', 24),
  (7, '2024-02-19', 35),
  (8, '2025-09-24', 15),
  (9, '2026-07-09', 7),
  (10, '2024-02-19', 3),
  (11, '2024-11-12', 21),
  (12, '2024-09-10', 19)
RETURNING *;

INSERT INTO objet (idPersonne, nomObjet, depotObjet, dateReception, categorieObjet, etatReception, poidsObjet, statutObjet, dateBoutique, prixObjet)
VALUES
  (1, 'tabouret de bar', 'Dépôt', '2026-06-24', 'mobilier', 'Bon état', 9, 'En rayon', '2026-06-26', 20.00),
  (1, 'tabouret de bar', 'Dépôt', '2026-06-24', 'mobilier', 'Bon état', 9, 'En rayon', '2026-06-26', 20.00),
  (1, 'tabouret de bar', 'Dépôt', '2026-06-24', 'mobilier', 'A réparer', 9, 'En réparation', null, null),
  (1, 'appareil à raclette', 'Dépôt', '2026-06-24', 'électroménager', 'A réparer', 1.2, 'Vendu', '2026-08-28', 15.00),
  (2, 'cocotte de cuisson', 'Dépôt', '2026-02-11', 'vaisselle', 'Bon état', 1.5, 'Vendu', '2026-02-11', 25.00),
  (2, 'console de jeux', 'Dépôt', '2026-06-24', 'matériel audio/vidéo', 'Bon état', 1.2, 'En rayon', '2026-06-26', 50.00),
  (2, 'canapé clic-clac', 'Dépôt', '2026-06-24', 'mobilier', 'Hors Service', 57, 'Recyclé', null, null),
  (2, 'commode', 'Dépôt', '2026-06-24', 'mobilier', 'A réparer', 37, 'En rayon', '2026-09-14', 45.00),
  (3, 'lave-linge', 'Collecte', '2026-08-29', 'électroménager', 'A réparer', 88, 'En rayon', '2026-09-14', 100.00),
  (3, 'transat', 'Collecte', '2026-08-29', 'jardin', 'Hors Service', 16, 'Recyclé', null, null),
  (3, 'sèche-cheveux', 'Collecte', '2026-08-29', 'électroménager', 'Bon état', 0.6, 'Vendu', '2026-08-31', 17.00),
  (7, 'grille-pain', 'Dépôt', '2026-09-12', 'électroménager', 'A réparer', 0.5, 'En réparation', null, null),
  (7, 'TV', 'Dépôt', '2026-09-12', 'matériel audio/vidéo', 'Bon état', 7.5, 'Vendu', '2026-09-15', 90.00),
  (7, 'cadre de lit', 'Dépôt', '2026-09-12', 'mobilier',  'A réparer', 62, 'En réparation', null, null),
  (12, 'ordinateur portable', 'Dépôt', '2026-07-09', 'matériel informatique', 'A réparer', 1.7, 'En rayon', '2026-09-15', 170.00),
  (12, 'cafetière', 'Dépôt', '2026-07-09', 'électroménager', 'A réparer', 0.9, 'En réparation', null, null),
  (12, 'ventilateur', 'Dépôt', '2026-07-09', 'électroménager', 'Bon état', 1.1, 'Vendu', '2026-07-10', 29.00),
  (13, 'armoire', 'Collecte', '2026-06-27', 'mobilier', 'A réparer', 37, 'En réparation', null, null),
  (13, 'lave-vaisselle', 'Collecte', '2026-06-27', 'électroménager',  'A réparer', 92, 'En réparation', null, null),
  (13, 'barbecue à gaz', 'Collecte', '2026-06-27', 'jardin', 'Bon état', 23, 'Vendu', '2026-07-02', 70.00),
  (14, 'vase', 'Dépôt', '2026-09-24', 'décoration', 'Bon état', 2, 'En rayon', '2026-09-26', 9.00),
  (14, 'amphore', 'Dépôt', '2026-09-24', 'décoration', 'Bon état', 6.2, 'En rayon', '2026-09-26', 16.00),
  (14, 'cache-pot de fleur', 'Dépôt', '2026-09-24', 'jardin', 'A réparer', 5.5, 'Recyclé', null, null),
  (14, 'lampe sur pied', 'Dépôt', '2026-09-24', 'décoration', 'Bon état', 3.1, 'Vendu', '2026-09-26', 25.00),
  (14, 'tapis de course', 'Dépôt', '2026-09-24', 'matériel de sport','A réparer', 39, 'En réparation', null, null),
  (14, 'lit bébé', 'Dépôt', '2026-09-24', 'mobilier', 'A réparer', 21, 'En réparation', null, null),
  (17, 'vélo', 'Dépôt', '2026-09-13', 'matériel de sport', 'Bon état', 12, 'Vendu', '2026-09-16', 109.00),
  (17, 'vélo', 'Dépôt', '2026-09-13', 'matériel de sport', 'A réparer', 10, 'En réparation', null, null),
  (17, 'aspirateur', 'Dépôt', '2026-09-13', 'électroménager', 'Bon état', 7, 'Vendu', '2026-09-16', 39.00),
  (17, 'jardinière', 'Dépôt', '2026-09-13', 'jardin', 'Bon état', 6.7, 'En rayon', '2026-09-16', 20.00),
  (17, 'tondeuse électrique', 'Dépôt', '2026-09-13', 'jardin', 'A réparer', 18, 'En réparation', null, null),
  (18, 'canapé avec méridienne', 'Collecte', '2026-10-18', 'mobilier', 'Bon état', 61, 'En rayon', '2026-10-26', 95.00),
  (18, 'fauteuil', 'Collecte', '2026-10-18', 'mobilier', 'Bon état', 47, 'Vendu', '2026-10-26', 65.00),
  (18, 'fauteuil', 'Collecte', '2026-10-18', 'mobilier', 'Bon état', 47, 'Vendu', '2026-10-26', 65.00),
  (18, 'table basse', 'Collecte', '2026-10-18', 'mobilier', 'A réparer', 15, 'En réparation', null, null),
  (23, 'table de jardin', 'Dépôt', '2026-11-16', 'jardin', 'Bon état', 11, 'En rayon', '2026-11-27', 70.00),
  (23, 'chaise de jardin', 'Dépôt', '2026-11-16', 'jardin', 'A réparer', 2.9, 'En réparation', null, null),
  (23, 'chaise de jardin', 'Dépôt', '2026-11-16', 'jardin', 'A réparer', 2.9, 'En réparation', null, null),
  (23, 'chaise de jardin', 'Dépôt', '2026-11-16', 'jardin', 'A réparer', 2.9, 'En réparation', null, null),
  (23, 'chaise de jardin', 'Dépôt', '2026-11-16', 'jardin', 'A réparer', 2.9, 'Recyclé', null, null),
  (23, 'parasol', 'Dépôt', '2026-11-16', 'jardin', 'Bon état', 1.8, 'En rayon', '2026-11-27', 9.00)
RETURNING *;

INSERT INTO vente (idPersonne, idObjet, quantite, remiseAdherent, totalPrixVente, dateVente, modeReglement)
VALUES
  (13, 5, 1, 'false', 25, '2026-02-11', 'Espèces'),
  (14, 11, 1, 'false', 17, '2026-09-09', 'Carte Bancaire'),
  (15, 17, 1, 'false', 29, '2026-07-13', 'Carte Bancaire'),
  (16, 27, 1, 'false', 109, '2026-10-14', 'Carte Bancaire'),
  (17, 33, 1, 'false', 65, '2026-11-02', 'Espèces'),
  (18, 20, 1, 'false', 70, '2026-07-07', 'Carte Bancaire'),
  (3, 13, 1, 'true', 72, '2026-09-24', 'Carte Bancaire'),
  (5, 24, 1, 'true', 20, '2026-10-02', 'Espèces'),
  (7, 29, 1, 'true', 31.20, '2026-10-27', 'Espèces'),
  (8, 4, 1, 'true', 12, '2026-12-03', 'Espèces'),
  (9, 34, 1, 'true', 52, '2026-11-25', 'Espèces')
RETURNING *;

INSERT INTO atelier (libelleAtelier, idBenevole, dateAtelier, dureeAtelier, nbPlaces)
VALUES
  ('MécaCycle', 9, '2026-10-11', 120, 6),
  ('DépannOrdi', 7, '2026-11-20', 60, 4),
  ('RemiseCouture', 8, '2026-11-27', 90, 10),
  ('ElecTips', 1, '2026-12-04', 120, 8)
RETURNING *;

INSERT INTO reparation (idObjet, tempsReparation, piecesDetachees, recyclage)
VALUES
  (3, 1.5, false, false),
  (12, 0.5, false, false),
  (14, 3, false, false),
  (16, 1, false, false),
  (18, 5.5, false, false),
  (19, 4, false, false),
  (23, 0.5, false, true),
  (25, 6.5, false, false),
  (26, 2.5, false, false),
  (28, 4.5, false, false),
  (31, 7.5, false, false),
  (35, 6, false, false),
  (37, 1, false,false),
  (38, 1.5, false, false),
  (39, 0.5, false, false),
  (40, 1, true, true)
RETURNING *;

INSERT INTO attributionReparation (idReparation, idBenevole, idObjet)
VALUES
  (1, 2, 3),
  (2, 1, 12),
  (3, 4, 14),
  (4, 1, 16),
  (5, 11, 18),
  (6, 9, 19),
  (7, 3, 23),
  (8, 1, 25),
  (9, 8, 26),
  (10, 9, 28),
  (11, 9, 31),
  (12, 4, 35),
  (13, 11, 37),
  (14, 4, 38),
  (15, 4, 39),
  (16, 11, 40)
  RETURNING *;

  INSERT INTO participationAtelier (libelleAtelier, idPersonne, presentAtelier)
VALUES
  ('MécaCycle', 20, 'true'),
  ('MécaCycle', 21, 'true'),
  ('MécaCycle', 22, 'true'),
  ('MécaCycle', 23, 'false'),
  ('DépannOrdi', 18, 'true'),
  ('DépannOrdi', 19, 'false'),
  ('DépannOrdi', 20, 'true'),
  ('DépannOrdi', 21, 'true'),
  ('RemiseCouture', 13, 'true'),
  ('RemiseCouture', 14, 'false'),
  ('RemiseCouture', 15, 'true'),
  ('RemiseCouture', 16, 'true'),
  ('ElecTips', 17, 'true'),
  ('ElecTips', 18, 'true'),
  ('ElecTips', 19, 'false')
  RETURNING *;

   INSERT INTO possedeCompetence (idBenevole, idCompetence)
VALUES
  (3, 1),
  (1, 2),
  (7, 3),
  (9, 4),
  (2, 5),
  (10, 6),
  (4, 1),
  (8, 2),
  (4, 5),
  (11, 5),
  (12, 3),
  (5, 5),
  (6, 2),
  (1, 4),
  (10, 1)
  RETURNING *;