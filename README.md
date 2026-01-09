# EventHub

## Description
EventHub est un projet de gestion de réservation de billets pour des événements culturels (concerts, théâtre, conférences, etc.), entièrement basé sur une **base de données MySQL**.  
Il permet de gérer :
- Les salles et leur capacité
- Les événements et leurs détails
- Les clients et leurs réservations
- Les paiements associés
- Les statistiques de ventes et historiques
- L’archivage des événements passés

## Technologies
- MySQL (créé et géré avec **MySQL Workbench**)  
- SQL standard pour la création des tables, contraintes et scripts

## Structure de la base de données

### Tables principales
- `Salle` : informations sur les salles et leur capacité
- `Evenement` : informations sur chaque événement
- `Place` : places disponibles par salle et type
- `Clients` : informations des clients
- `Reservation` : réservations des clients
- `Paiement` : paiements associés aux réservations
- `Statistique_evenement` : statistiques de vente par événement

### Tables historiques
- `Historique_reservation` : suivi des modifications des réservations
- `Historique_paiement` : suivi des modifications des paiements

### Tables d’archive
- `Evenement_Archive` : conservation des événements passés

## Procédures et fonctions
Le projet inclut plusieurs **procédures et fonctions SQL** pour gérer les réservations, les paiements et les statistiques de vente.  
Ces éléments sont documentés dans le script SQL fourni et peuvent être exécutés directement dans MySQL Workbench.

## Instructions pour utiliser la base
1. Ouvrir **MySQL Workbench** et se connecter à votre serveur local (XAMPP ou autre)
2. Exécuter le script SQL fourni :
   - Le script crée automatiquement la base de données `EventHub`
   - Il crée toutes les tables, contraintes, procédures et fonctions
3. Les requêtes et procédures peuvent ensuite être exécutées directement pour tester la base


## Auteur
- Barry Elhadj Aliou – [GitHub](https://github.com/elhadj-aliou-barry)
- Diakité Karim (Kardiak) – [GitHub](https://github.com/karim-dkt)
