# Rapport des 10 requêtes de vérification

Ce rapport suit les dix points du brief CEF (page 2). Les résultats attendus ci-dessous sont établis à partir des données des classeurs Excel fournis.

**Résultat obtenu :** à renseigner après exécution du script `sql/03_requetes.sql` dans MySQL. Il n'est pas possible de présenter un résultat comme « obtenu » sans avoir exécuté les requêtes sur le serveur MySQL cible. Si le résultat exécuté correspond au résultat attendu, inscrire « Conforme ». Sinon, coller le résultat et expliquer l'écart.

## 1. Noms des focaccias par ordre alphabétique croissant

- **But :** vérifier le catalogue et son tri alphabétique.
- **SQL :** `SELECT nom FROM focaccia ORDER BY nom ASC;`
- **Résultat attendu :** Américaine ; Emmentalaccia ; Gorgonzollaccia ; Hawaienne ; Mozaccia ; Paysanne ; Raclaccia ; Tradizione.
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** les huit focaccias présentes dans le fichier `focaccia.xlsx` doivent apparaître une seule fois.

## 2. Nombre total d'ingrédients

- **But :** compter les ingrédients du référentiel.
- **SQL :** `SELECT COUNT(*) AS nombre_total_ingredients FROM ingredient;`
- **Résultat attendu :** 25.
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** le classeur `ingredient.xlsx` contient 25 ingrédients.

## 3. Prix moyen des focaccias

- **But :** calculer le prix moyen du catalogue.
- **SQL :** `SELECT ROUND(AVG(prix), 2) AS prix_moyen FROM focaccia;`
- **Résultat attendu :** 10,38 € (moyenne exacte avant arrondi : 10,375 €).
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** l'arrondi à deux décimales est appliqué par SQL.

## 4. Boissons avec leur marque, triées par nom de boisson

- **But :** vérifier la relation entre `boisson` et `marque`.
- **SQL :** jointure de `boisson` et `marque`, tri sur le nom de la boisson (voir requête 4 de `sql/03_requetes.sql`).
- **Résultat attendu :** 12 boissons : Capri-sun (Coca-cola), Coca-cola original (Coca-cola), Coca-cola zéro (Coca-cola), Eau de source (Cristalline), Fanta citron (Coca-cola), Fanta orange (Coca-cola), Lipton Peach (Pepsico), Lipton zéro citron (Pepsico), Monster energy ultra blue (Monster), Monster energy ultra gold (Monster), Pepsi (Pepsico), Pepsi Max Zéro (Pepsico).
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** chaque boisson doit être associée à la marque indiquée dans `boisson.xlsx`.

## 5. Ingrédients de la Raclaccia

- **But :** retrouver les ingrédients d'une focaccia précise et leurs quantités.
- **SQL :** jointure de `focaccia`, `comprend` et `ingredient`, filtrée sur `Raclaccia` (voir requête 5 du script).
- **Résultat attendu :** Ail (2 g), Base Tomate (200 g), Champignon (40 g), Cresson (20 g), Parmesan (50 g), Poivre (1 g), Raclette (50 g).
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** les quantités par défaut proviennent du tableau de quantités du classeur `focaccia.xlsx` ; une quantité indiquée entre parenthèses dans une recette remplace la quantité par défaut.

## 6. Nombre d'ingrédients pour chaque focaccia

- **But :** compter les ingrédients associés à chaque focaccia.
- **SQL :** jointure externe gauche et `COUNT` (voir requête 6 du script).
- **Résultat attendu :** Américaine 8 ; Emmentalaccia 7 ; Gorgonzollaccia 8 ; Hawaienne 9 ; Mozaccia 10 ; Paysanne 12 ; Raclaccia 7 ; Tradizione 9.
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** chaque focaccia doit apparaître, même si elle n'avait aucune association (grâce au `LEFT JOIN`).

## 7. Focaccia qui a le plus d'ingrédients

- **But :** identifier la ou les focaccias ayant le nombre maximal d'ingrédients.
- **SQL :** agrégation avec sous-requête et `HAVING` (voir requête 7 du script).
- **Résultat attendu :** Paysanne — 12 ingrédients.
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** la requête gère aussi les ex-aequo éventuels.

## 8. Focaccias qui contiennent de l'ail

- **But :** retrouver les recettes utilisant l'ingrédient Ail.
- **SQL :** jointure des trois tables et filtre `i.nom = 'Ail'` (voir requête 8 du script).
- **Résultat attendu :** Gorgonzollaccia ; Mozaccia ; Paysanne ; Raclaccia.
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** chaque focaccia doit apparaître une seule fois.

## 9. Ingrédients inutilisés

- **But :** repérer les ingrédients du référentiel qui ne sont associés à aucune focaccia.
- **SQL :** `LEFT JOIN` puis filtre sur l'absence d'association (voir requête 9 du script).
- **Résultat attendu :** Salami ; Tomate cerise.
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** ces deux ingrédients figurent dans `ingredient.xlsx`, mais dans aucune des huit recettes fournies.

## 10. Focaccias sans champignons

- **But :** lister les recettes ne contenant pas l'ingrédient Champignon.
- **SQL :** `NOT EXISTS` sur l'association avec Champignon (voir requête 10 du script).
- **Résultat attendu :** Américaine ; Hawaienne.
- **Résultat obtenu :** à compléter après exécution.
- **Commentaire :** `NOT EXISTS` permet d'exclure toute focaccia ayant au moins une association avec Champignon.
