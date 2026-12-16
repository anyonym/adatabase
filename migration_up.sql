-- Active: 1797260771797@@127.0.0.1@5432
CREATE TYPE depot AS ENUM ('Dépôt', 'Collecte');

CREATE TYPE etat AS ENUM ('Bon état', 'A réparer', 'Hors Service');

CREATE TYPE statut AS ENUM ('Arrivé', 'En réparation', 'En rayon', 'Vendu', 'Recyclé');

CREATE TYPE reglement AS ENUM ('Espèces', 'Carte Bancaire', 'Chèque');

CREATE TABLE personne (
  idPersonne SERIAL PRIMARY KEY,
  nom VARCHAR (50) NOT NULL,
  prenom VARCHAR (50) NOT NULL,
  tel VARCHAR (10) NOT NULL,
  mail VARCHAR (50) NOT NULL
);

CREATE TABLE competence (
  idCompetence SERIAL PRIMARY KEY,
  libelleComp VARCHAR (50) NOT NULL
);

CREATE TABLE benevole (
  idBenevole SERIAL PRIMARY KEY,
  idPersonne INTEGER NOT NULL REFERENCES personne(idPersonne),
  dateAdhesion DATE NOT NULL,
  nbReparation NUMERIC (2) NOT NULL
);

CREATE TABLE objet (
  idObjet SERIAL PRIMARY KEY,
  idPersonne INTEGER NOT NULL REFERENCES personne(idPersonne),
  nomObjet VARCHAR (50) NOT NULL,
  depotObjet depot DEFAULT 'Dépôt',
  dateReception TIMESTAMP NOT NULL,
  categorieObjet VARCHAR (50) NOT NULL,
  etatReception etat DEFAULT 'Bon état',
  poidsObjet NUMERIC (4) NOT NULL,
  statutObjet statut DEFAULT 'Arrivé',
  dateBoutique DATE,
  prixObjet NUMERIC (8)  
);

CREATE TABLE vente (
  numFacture SERIAL PRIMARY KEY,
  idPersonne INTEGER NOT NULL REFERENCES personne(idPersonne),
  idObjet INTEGER NOT NULL REFERENCES objet(idObjet),
  quantite INTEGER NOT NULL,
  remiseAdherent BOOLEAN DEFAULT false,
  totalPrixVente NUMERIC (8) NOT NULL,
  dateVente TIMESTAMP NOT NULL,
  modeReglement reglement DEFAULT 'Carte Bancaire'
);

CREATE TABLE atelier (
  libelleAtelier VARCHAR (50) NOT NULL UNIQUE PRIMARY KEY,
  idBenevole INTEGER NOT NULL REFERENCES benevole(idBenevole),
  dateAtelier DATE NOT NULL,
  dureeAtelier NUMERIC (3) NOT NULL,
  nbPlaces NUMERIC (2) NOT NULL
);

CREATE TABLE reparation (
  idReparation SERIAL PRIMARY KEY,
  idObjet INTEGER NOT NULL REFERENCES objet(idObjet),
  tempsReparation NUMERIC (3),
  piecesDetachees BOOLEAN DEFAULT false,
  recyclage BOOLEAN DEFAULT false
);

CREATE TABLE attributionReparation (
  idReparation INTEGER NOT NULL REFERENCES reparation(idReparation),
  idBenevole INTEGER NOT NULL REFERENCES benevole(idBenevole),
  idObjet INTEGER NOT NULL REFERENCES objet(idObjet)
);

CREATE TABLE participationAtelier (
  libelleAtelier VARCHAR (50) NOT NULL REFERENCES atelier(libelleAtelier),
  idPersonne INTEGER NOT NULL REFERENCES personne(idPersonne),
  presentAtelier BOOLEAN DEFAULT false
);

CREATE TABLE possedeCompetence (
  idBenevole INTEGER NOT NULL REFERENCES benevole(idBenevole),
  idCompetence INTEGER NOT NULL REFERENCES competence(idCompetence)
);