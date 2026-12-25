# Projet Tifosi - Base de données MySQL

## Présentation

Ce projet a été réalisé dans le cadre de ma formation
Développeur Web et Web Mobile au Centre Européen de Formation (CEF).

L'objectif est de créer une base de données pour Tifosi,
un restaurant italien spécialisé dans les focaccias.

La base de données permet de gérer :
- Les focaccias et leurs prix
- Les ingrédients et leurs quantités
- Les boissons
- Les marques des boissons
- Les menus
- Les clients et leurs achats

## Technologies utilisées

- MySQL 8.0
- MySQL Workbench
- SQL
- Visual Studio Code
- Git et GitHub

## Structure du projet

tifosi/
│
├── sql/
│   ├── 01_creation.sql
│   ├── 02_insertion.sql
│   └── 03_requetes.sql
│
├── controle_donnees.md
├── modele_relationnel.md
├── rapport_requetes.md
└── README.md

## Base de données

La base de données s'appelle `tifosi`.

Elle contient 10 tables :

1. ingredient
2. focaccia
3. comprend
4. marque
5. boisson
6. menu
7. est_constitue
8. contient
9. client
10. achete

Les tables sont reliées entre elles grâce aux clés
primaires et aux clés étrangères.

## Données utilisées

Les données proviennent de quatre fichiers Excel :

- ingredient.xlsx : 25 ingrédients
- focaccia.xlsx : 8 focaccias
- boisson.xlsx : 12 boissons
- marque.xlsx : 4 marques

Les ingrédients sont associés aux focaccias avec
leurs quantités respectives.

Les tables concernant les clients et les menus
restent vides car aucune donnée n'a été fournie.

## Installation

1. Installer MySQL et MySQL Workbench.
2. Ouvrir MySQL Workbench.
3. Se connecter au serveur MySQL local.
4. Exécuter le fichier `01_creation.sql`.
5. Exécuter le fichier `02_insertion.sql`.
6. Exécuter le fichier `03_requetes.sql`.

Les scripts doivent être exécutés dans cet ordre.

## Requêtes SQL

Le projet contient 10 requêtes de vérification :

1. Afficher les focaccias par ordre alphabétique.
2. Compter le nombre total d'ingrédients.
3. Calculer le prix moyen des focaccias.
4. Afficher les boissons avec leur marque.
5. Afficher les ingrédients de la Raclaccia.
6. Compter les ingrédients de chaque focaccia.
7. Trouver la focaccia avec le plus d'ingrédients.
8. Afficher les focaccias contenant de l'ail.
9. Afficher les ingrédients inutilisés.
10. Afficher les focaccias sans champignons.

## Résultats attendus

Après l'importation des données :

- 25 ingrédients
- 8 focaccias
- 12 boissons
- 4 marques
- 70 associations entre focaccias et ingrédients
- Prix moyen des focaccias : 10,38 €
- Focaccia avec le plus d'ingrédients : Paysanne (12)
- Ingrédients inutilisés : Salami et Tomate cerise
- Focaccias sans champignons : Américaine et Hawaienne

Ces résultats doivent être vérifiés après
l'exécution des requêtes dans MySQL.

## Sécurité

La base de données utilise :

- Des clés primaires
- Des clés étrangères
- Des contraintes NOT NULL
- Des contraintes UNIQUE
- Des contrôles sur les prix et les quantités

Un utilisateur MySQL spécifique est prévu pour
administrer la base de données.

Les mots de passe personnels ne doivent pas
être publiés sur GitHub.

## Auteur

Mouloud Salah

Projet réalisé dans le cadre de la formation
Développeur Web et Web Mobile au CEF.