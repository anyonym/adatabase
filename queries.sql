-- Active: 1797260771797@@127.0.0.1@5432@adatabase

-- Combien d'objets avons-nous reçus le mois dernier, et quel poids total ?
SELECT COUNT(*)
FROM objet
WHERE dateReception >= date_trunc('month', CURRENT_DATE - INTERVAL '1 month') AND dateReception < date_trunc('month', CURRENT_DATE);

-- Quels objets sont actuellement en rayon, et depuis combien de temps ?
SELECT nomObjet, (CURRENT_DATE - dateBoutique) AS nbJours, dateBoutique
FROM objet
WHERE statutObjet = 'En rayon' AND dateBoutique::date >= CURRENT_DATE - INTERVAL '6 months'
ORDER BY dateBoutique;

-- Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?
SELECT categorieObjet, COUNT(categorieObjet) AS nbVentes
FROM objet
WHERE statutObjet = 'Vendu'
GROUP BY categorieObjet;

SELECT categorieObjet, SUM(v.totalPrixVente) AS chiffreAffaires
FROM objet o
JOIN vente v ON v.idObjet = o.idObjet
WHERE statutObjet = 'Vendu'
GROUP BY o.categorieObjet;

-- Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?
SELECT COUNT(tempsReparation)
FROM reparation;

-- Quel est le taux de réussite des réparations, par bénévole et globalement ?

-- Quelles personnes nous ont fait plus de trois dépôts ?
SELECT p.nom, p.prenom, o.idPersonne
FROM personne p
JOIN objet o ON o.idPersonne = p.idPersonne

-- Quel poids total avons-nous détourné de la déchetterie (tout ce qui n'est pas recyclé) ?
SELECT SUM(poidsObjet) poidsTotalKg
FROM objet
WHERE statutObjet != 'Recyclé';

-- Quel est le taux de présence réelle sur nos ateliers ?


-- Quels bénévoles ont la compétence « électricité » ?
SELECT b.idBenevole, p.nom, p.prenom
FROM benevole b
JOIN personne p ON p.idPersonne = b.idPersonne
JOIN possedeCompetence c ON c.idBenevole = b.idBenevole
WHERE c.idCompetence = 2

-- Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?
SELECT nomObjet, dateBoutique
FROM objet
WHERE statutObjet = 'En rayon' AND dateBoutique::date <= '2026-06-17'
ORDER BY dateBoutique;