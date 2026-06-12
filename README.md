🏨 Gestion de Base de Données d'Hôtel
📋 Description du projet

Ce projet a été réalisé dans le cadre d'une mission confiée par Hospitality Solutions.

L'objectif est de concevoir et implémenter une base de données relationnelle permettant de centraliser la gestion des activités d'un hôtel. Avant ce projet, l'hôtel utilisait des registres papier et plusieurs fichiers Excel, ce qui entraînait des erreurs, des doublons et une difficulté à suivre les réservations, les chambres et les paiements.

La solution proposée permet de stocker, consulter et analyser efficacement les données relatives aux clients, réservations, chambres, séjours et paiements.

🎯 Objectifs
Centraliser toutes les données de l'hôtel.
Réduire les erreurs et les doublons.
Faciliter le suivi des réservations et des chambres.
Automatiser la gestion des paiements.
Produire rapidement des statistiques et rapports.
Améliorer la recherche et la consultation des informations.
👥 Acteurs du système
Administrateur de base de données
Créer et gérer la base de données.
Créer les tables et les relations.
Alimenter la base avec des données.
Produire des requêtes d'analyse.
Réceptionniste
Consulter les réservations.
Vérifier la disponibilité des chambres.
Enregistrer les clients.
Client
Effectuer une réservation.
Réaliser un paiement.
Effectuer un séjour à l'hôtel.
📚 User Stories
US1 – Analyse du besoin

En tant que concepteur de base de données, je dois analyser les besoins du client afin d'identifier les données à gérer et les règles de gestion.

US2 – Conception fonctionnelle

En tant que concepteur, je dois rédiger les User Stories et les cas d'utilisation afin de formaliser les besoins métier.

US3 – Identification des acteurs

En tant que concepteur, je dois identifier les acteurs et leurs interactions avec le système.

US4 – Modélisation des données

En tant que concepteur, je dois construire le Modèle Conceptuel de Données (MCD).

US5 – Conception logique

En tant que concepteur, je dois transformer le MCD en Modèle Logique de Données (MLD).

US6 – Création de la base de données

En tant qu'administrateur, je dois créer une base de données respectant les règles de normalisation.

US7 – Création des tables

En tant qu'administrateur, je dois créer les tables avec leurs clés primaires et étrangères.

US8 – Alimentation de la base

En tant qu'administrateur, je dois insérer des données de test.

US9 – Consultation des données

En tant qu'administrateur, je dois interroger les données afin d'obtenir des informations utiles.

US10 – Analyse des données

En tant qu'administrateur, je dois produire des statistiques et des rapports.

🗂️ Modélisation de la base de données
Entités principales
Client
Réservation
Chambre
Type_Chambre
Paiement
Séjour
Relations
Un client peut effectuer plusieurs réservations.
Une réservation est associée à un paiement.
Une réservation peut concerner une ou plusieurs chambres.
Une chambre appartient à un type de chambre.
Une réservation peut générer un séjour.
🛠️ Technologies utilisées
MySQL
phpMyAdmin
XAMPP
Draw.io / Looping (MCD & MLD)
📁 Structure du projet
/
├── database.sql
├── README.md
├── MCD.png
├── MLD.png
└── docs/
🚀 Installation
1. Démarrer XAMPP

Lancer :

Apache
MySQL
2. Ouvrir phpMyAdmin

Accéder à :

http://localhost/phpmyadmin
3. Créer une base de données
CREATE DATABASE hotel_management;
4. Importer le script SQL

Importer le fichier :

database.sql
🔍 Exemples de requêtes
Liste des clients
SELECT * FROM CLIENT;
Réservations confirmées
SELECT *
FROM RESERVATION
WHERE status_reservation = 'Confirmée';
Chambres disponibles
SELECT *
FROM CHAMBRE
WHERE status = 'Disponible';
Nombre de réservations par statut
SELECT status_reservation, COUNT(*) AS total
FROM RESERVATION
GROUP BY status_reservation;
Montant total des paiements
SELECT SUM(montant_paiment) AS total_revenus
FROM PAIMENT;
📊 Normalisation

La base de données respecte les principes suivants :

Première forme normale (1FN)
Deuxième forme normale (2FN)
Troisième forme normale (3FN)

Les clés primaires, clés étrangères et contraintes d'intégrité assurent la cohérence des données.

📦 Livrables
database.sql
MCD.png / MCD.pdf
MLD.png / MLD.pdf
README.md
✅ Résultats obtenus
Centralisation des données de l'hôtel.
Réduction des erreurs de saisie.
Meilleure gestion des réservations.
Suivi efficace des chambres et des paiements.
Production rapide de statistiques et rapports.
Base de données relationnelle fonctionnelle sous XAMPP/phpMyAdmin.# Syst-me-de-Gestion-H-teli-re