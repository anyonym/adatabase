-- Active: 1797260771797@@127.0.0.1@5432@adatabase
INSERT INTO personne (idPersonne, nom, prenom, tel, mail)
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
  ('Doris', 'Camille', '0660319755', 'dodocamille@exemple.com'),
RETURNING *;

INSERT INTO competence (idCompetence, libelleComp)
VALUES
  ('couture'),
  ('électricité')
  ('informatique'),
  ('mécanique'),
  ('menuiserie'),
  ('vente'),
RETURNING *;

