-- Active: 1797260771797@@127.0.0.1@5432@adatabase
DELETE 
FROM possedeCompetence;

DELETE 
FROM participationAtelier;

DELETE 
FROM attributionReparation;

DELETE 
FROM reparation;

DELETE 
FROM atelier;

DELETE 
FROM vente;

DELETE 
FROM objet;

DELETE 
FROM benevole;

DELETE 
FROM competence;

DELETE 
FROM personne;

DROP TABLE IF EXISTS possedeCompetence;

DROP TABLE IF EXISTS participationAtelier;

DROP TABLE IF EXISTS attributionReparation;

DROP TABLE IF EXISTS reparation;

DROP TABLE IF EXISTS atelier;

DROP TABLE IF EXISTS vente;

DROP TABLE IF EXISTS objet;

DROP TABLE IF EXISTS benevole;

DROP TABLE IF EXISTS competence;

DROP TABLE IF EXISTS personne;

DROP TYPE IF EXISTS "reglement";

DROP TYPE IF EXISTS "statut";

DROP TYPE IF EXISTS "etat";

DROP TYPE IF EXISTS "depot";

