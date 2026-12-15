-- Active: 1797260771797@@127.0.0.1@5432@adatabase
CREATE TYPE depot AS ENUM ('Dépôt', 'Collecte');

CREATE TYPE etat AS ENUM ('Bon état', 'A réparer', 'Hors Service');

CREATE TYPE statut AS ENUM ('Arrivé', 'En réparation', 'En rayon', 'Vendu', 'Recyclé');

CREATE TYPE reglement AS ENUM ('Espèces', 'Carte bancaire', 'Chèque');

CREATE TABLE personne (
  id SERIAL PRIMARY KEY,
  nom VARCHAR (50) NOT NULL,
  prenom VARCHAR (50) NOT NULL,
  tel NUMERIC (10) NOT NULL,
  mail VARCHAR (50) NOT NULL
);

CREATE TABLE competence (
  id INTEGER PRIMARY KEY,
  libelleComp VARCHAR (50) NOT NULL
);

CREATE TABLE benevole (
  id SERIAL PRIMARY KEY,
  personne_id INTEGER NOT NULL REFERENCES personne(id),
  nbReparation NUMERIC (2) NOT NULL,
  date_adhesion DATE NOT NULL
);

CREATE TABLE objet (
  id SERIAL PRIMARY KEY,
  personne_id INTEGER NOT NULL REFERENCES personne(id),
  depotObjet depot DEFAULT 'Dépôt',
  dateReception TIMESTAMP NOT NULL,
  categorieObjet VARCHAR (50) NOT NULL,
  etatReception etat DEFAULT 'Bon état',
  poidsObjet NUMERIC (4) NOT NULL,
  statutObjet statut DEFAULT 'Arrivé',
  dateBoutique DATE,
  prixObjet NUMERIC (8) NOT NULL 
);

CREATE TABLE vente (
  numFacture SERIAL PRIMARY KEY,
  personne_id INTEGER NOT NULL REFERENCES personne(id),
  venteAdherent BOOLEAN DEFAULT false,
  totalPrixVente NUMERIC (8) NOT NULL,
  dateVente TIMESTAMP NOT NULL,
  modeReglement reglement DEFAULT 'Carte Bancaire'
);

CREATE TABLE atelier (
  id SERIAL PRIMARY KEY,
  benevole_id INTEGER NOT NULL REFERENCES benevole(id),
  libelleAtelier VARCHAR (50) NOT NULL,
  dateAtelier DATE NOT NULL,
  nbPlaces NUMERIC (2) NOT NULL
);

CREATE TABLE reparation (
  id SERIAL PRIMARY KEY,
  objet_id INTEGER NOT NULL REFERENCES objet(id),
  tempsReparation NUMERIC (3),
  piecesDetachees BOOLEAN DEFAULT false,
  recyclage BOOLEAN DEFAULT false
);

