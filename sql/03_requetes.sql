-- Projet CEF : Le Tifosi - 10 requêtes de vérification
USE tifosi;

-- 1. Noms des focaccias par ordre alphabétique croissant.
SELECT nom FROM focaccia ORDER BY nom ASC;

-- 2. Nombre total d'ingrédients référencés.
SELECT COUNT(*) AS nombre_total_ingredients FROM ingredient;

-- 3. Prix moyen des focaccias.
SELECT ROUND(AVG(prix), 2) AS prix_moyen FROM focaccia;

-- 4. Boissons et marque associée, triées par nom de boisson.
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b INNER JOIN marque m ON m.id_marque = b.id_marque
ORDER BY b.nom ASC;

-- 5. Ingrédients de la Raclaccia.
SELECT i.nom AS ingredient, c.quantite
FROM focaccia f
INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
INNER JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE f.nom = 'Raclaccia'
ORDER BY i.nom ASC;

-- 6. Nom de chaque focaccia et nombre de ses ingrédients.
SELECT f.nom, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f LEFT JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY f.nom ASC;

-- 7. Focaccia(s) ayant le plus grand nombre d'ingrédients (gère les ex-aequo).
SELECT f.nom, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
GROUP BY f.id_focaccia, f.nom
HAVING COUNT(c.id_ingredient) = (
  SELECT MAX(nb) FROM (
    SELECT COUNT(*) AS nb FROM comprend GROUP BY id_focaccia
  ) AS comptages
);

-- 8. Focaccias contenant de l'ail.
SELECT DISTINCT f.nom
FROM focaccia f
INNER JOIN comprend c ON c.id_focaccia = f.id_focaccia
INNER JOIN ingredient i ON i.id_ingredient = c.id_ingredient
WHERE i.nom = 'Ail'
ORDER BY f.nom ASC;

-- 9. Ingrédients qui ne sont utilisés dans aucune focaccia.
SELECT i.nom
FROM ingredient i LEFT JOIN comprend c ON c.id_ingredient = i.id_ingredient
WHERE c.id_ingredient IS NULL
ORDER BY i.nom ASC;

-- 10. Focaccias qui ne contiennent pas de champignons.
SELECT f.nom
FROM focaccia f
WHERE NOT EXISTS (
  SELECT 1
  FROM comprend c INNER JOIN ingredient i ON i.id_ingredient = c.id_ingredient
  WHERE c.id_focaccia = f.id_focaccia AND i.nom = 'Champignon'
)
ORDER BY f.nom ASC;
