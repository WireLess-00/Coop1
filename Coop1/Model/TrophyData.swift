//
//  TrophyData.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import Foundation

struct Trophy: Identifiable {
    let id = UUID()
    let gameName: String
    let name: String
    let badge: String
    let progress: Int // de 0 à 100
    let date: String
    var showInHub = false // true = affiché dans le Hub
}

let trophyList: [Trophy] = [

    Trophy(gameName: "Grand Theft Auto VI", name: "Bienvenue à Leonida", badge: "Touriste", progress: 20, date: "20 Nov, 2026"),
    Trophy(gameName: "Grand Theft Auto VI", name: "Premier Braquage", badge: "Cambrioleur", progress: 40, date: "22 Nov, 2026"),
    Trophy(gameName: "Grand Theft Auto VI", name: "Pied au Plancher", badge: "Pilote", progress: 60, date: "25 Nov, 2026"),
    Trophy(gameName: "Grand Theft Auto VI", name: "Plus Vite que la Police", badge: "Fugitif", progress: 80, date: "28 Nov, 2026"),
    Trophy(gameName: "Grand Theft Auto VI", name: "Roi de Vice City", badge: "Légende", progress: 100, date: "5 Déc, 2026"),

    Trophy(gameName: "Baldur's Gate 3", name: "Évadé du Nautiloïde", badge: "Rescapé", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "Baldur's Gate 3", name: "Premier Compagnon", badge: "Recruteur", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "Baldur's Gate 3", name: "Repos Bien Mérité", badge: "Campeur", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "Baldur's Gate 3", name: "Jet Parfait", badge: "Chanceux", progress: 80, date: "19 Oct, 2026"),
    Trophy(gameName: "Baldur's Gate 3", name: "Allié de Tous", badge: "Diplomate", progress: 100, date: "9 Nov, 2026"),

    Trophy(gameName: "Zelda : Tears of the Kingdom", name: "Premier Sanctuaire", badge: "Explorateur", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "Zelda : Tears of the Kingdom", name: "Ultramain Maîtrisée", badge: "Bricoleur", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "Zelda : Tears of the Kingdom", name: "Engin Volant", badge: "Ingénieur", progress: 60, date: "12 Oct, 2026"),
    Trophy(gameName: "Zelda : Tears of the Kingdom", name: "Dans le Ciel d'Hyrule", badge: "Aventurier", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "Zelda : Tears of the Kingdom", name: "Premier Sage Réveillé", badge: "Héros", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "Red Dead Redemption 2", name: "Un Hors-la-loi est Né", badge: "Recrue", progress: 20, date: "1 Oct, 2026"),
    Trophy(gameName: "Red Dead Redemption 2", name: "Première Chasse", badge: "Chasseur", progress: 40, date: "9 Oct, 2026"),
    Trophy(gameName: "Red Dead Redemption 2", name: "Un Cheval, un Ami", badge: "Cavalier", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "Red Dead Redemption 2", name: "Camp Amélioré", badge: "Bras Droit", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "Red Dead Redemption 2", name: "Au Cœur de la Bande", badge: "Vétéran", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "Stardew Valley", name: "Fermier Débutant", badge: "Greenhorn", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "Stardew Valley", name: "Bonne Amitié", badge: "Voisin", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "Stardew Valley", name: "Dix Coups de Main", badge: "Serviable", progress: 60, date: "5 Nov, 2026"),
    Trophy(gameName: "Stardew Valley", name: "Artisan du Village", badge: "Bricoleur", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "Stardew Valley", name: "Éleveur Prospère", badge: "Cowpoke", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "Rocket League", name: "Premier But", badge: "Buteur", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "Rocket League", name: "Un Arrêt Décisif", badge: "Gardien", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "Rocket League", name: "Hat-Trick", badge: "Attaquant", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "Rocket League", name: "Dix Victoires", badge: "Gagnant", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "Rocket League", name: "But Aérien", badge: "Acrobate", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "Hades II", name: "Premier Départ", badge: "Sorcière", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "Hades II", name: "Arcane Équipé", badge: "Arcaniste", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "Hades II", name: "Bénédiction d'un Dieu", badge: "Élue", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "Hades II", name: "Premier Boss Vaincu", badge: "Pourfendeuse", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "Hades II", name: "Retour à la Surface", badge: "Exploratrice", progress: 100, date: "2 Nov, 2026"),

    Trophy(gameName: "Outer Wilds", name: "Premier Décollage", badge: "Cosmonaute", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "Outer Wilds", name: "Message des Nomaï", badge: "Curieux", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "Outer Wilds", name: "Atterrissage Lunaire", badge: "Astronaute", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "Outer Wilds", name: "Trou Blanc Visité", badge: "Navigateur", progress: 80, date: "19 Oct, 2026"),
    Trophy(gameName: "Outer Wilds", name: "Système Solaire Exploré", badge: "Explorateur", progress: 100, date: "9 Nov, 2026"),

    Trophy(gameName: "Clair Obscur: Expedition 33", name: "Départ de l'Expédition", badge: "Expéditionnaire", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "Clair Obscur: Expedition 33", name: "Première Parade", badge: "Parade Parfaite", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "Clair Obscur: Expedition 33", name: "Esquive Parfaite", badge: "Danseur", progress: 60, date: "12 Oct, 2026"),
    Trophy(gameName: "Clair Obscur: Expedition 33", name: "Un Nouveau Compagnon", badge: "Ami", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "Clair Obscur: Expedition 33", name: "Premier Acte Terminé", badge: "Survivant", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "Animal Crossing: New Horizons", name: "Bienvenue sur l'Île", badge: "Résident", progress: 20, date: "1 Oct, 2026"),
    Trophy(gameName: "Animal Crossing: New Horizons", name: "Première Pêche", badge: "Pêcheur", progress: 40, date: "9 Oct, 2026"),
    Trophy(gameName: "Animal Crossing: New Horizons", name: "De la Tente à la Maison", badge: "Propriétaire", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "Animal Crossing: New Horizons", name: "Musée Ouvert", badge: "Conservateur", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "Animal Crossing: New Horizons", name: "Île Trois Étoiles", badge: "Architecte", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "Forza Horizon 5", name: "Bienvenue au Festival", badge: "Pilote", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "Forza Horizon 5", name: "Première Course Gagnée", badge: "Vainqueur", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "Forza Horizon 5", name: "Radar Flashé", badge: "Rapide", progress: 60, date: "5 Nov, 2026", showInHub: true),
    Trophy(gameName: "Forza Horizon 5", name: "Dérapage Contrôlé", badge: "Drifteur", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "Forza Horizon 5", name: "Garage Bien Rempli", badge: "Collectionneur", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "Valheim", name: "Premier Arbre Abattu", badge: "Bûcheron", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "Valheim", name: "Camp Établi", badge: "Colon", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "Valheim", name: "Eikthyr Vaincu", badge: "Chasseur", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "Valheim", name: "Navire Construit", badge: "Navigateur", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "Valheim", name: "L'Ancien Vaincu", badge: "Pourfendeur", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "Celeste", name: "Cité Oubliée", badge: "Grimpeur", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "Celeste", name: "Vieux Site", badge: "Randonneur", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "Celeste", name: "Vingt Fraises", badge: "Cueilleur", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "Celeste", name: "Cœur de Cristal", badge: "Cristallin", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "Celeste", name: "Sommet Atteint", badge: "Alpiniste", progress: 100, date: "2 Nov, 2026"),

    Trophy(gameName: "Super Mario Bros. Wonder", name: "Premier Monde", badge: "Voyageur", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "Super Mario Bros. Wonder", name: "Première Fleur Prodige", badge: "Curieux", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "Super Mario Bros. Wonder", name: "Badge Équipé", badge: "Collectionneur", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "Super Mario Bros. Wonder", name: "Mille Pièces", badge: "Riche", progress: 80, date: "19 Oct, 2026"),
    Trophy(gameName: "Super Mario Bros. Wonder", name: "Bowser Battu", badge: "Héros", progress: 100, date: "9 Nov, 2026"),

    Trophy(gameName: "Spiritfarer", name: "Premier Passager", badge: "Passeuse", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "Spiritfarer", name: "Bateau Agrandi", badge: "Capitaine", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "Spiritfarer", name: "Un Câlin Réconfortant", badge: "Tendre", progress: 60, date: "12 Oct, 2026"),
    Trophy(gameName: "Spiritfarer", name: "Cuisinière Émérite", badge: "Cuistot", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "Spiritfarer", name: "Premier Adieu", badge: "Compagnon", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "Alien : Isolation", name: "Première Cachette", badge: "Discret", progress: 20, date: "1 Oct, 2026"),
    Trophy(gameName: "Alien : Isolation", name: "Détecteur Activé", badge: "Survivante", progress: 40, date: "9 Oct, 2026"),
    Trophy(gameName: "Alien : Isolation", name: "Lance-flammes Trouvé", badge: "Armée", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "Alien : Isolation", name: "Accès Piraté", badge: "Technicienne", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "Alien : Isolation", name: "Face à l'Alien", badge: "Rescapée", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "The Talos Principle 2", name: "Premier Puzzle", badge: "Penseur", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "The Talos Principle 2", name: "Dix Étoiles", badge: "Énigmatique", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "The Talos Principle 2", name: "Lecture Terminale", badge: "Philosophe", progress: 60, date: "5 Nov, 2026"),
    Trophy(gameName: "The Talos Principle 2", name: "Île Explorée", badge: "Voyageur", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "The Talos Principle 2", name: "Puzzle Impossible", badge: "Architecte", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "Minecraft", name: "Récolter du Bois", badge: "Bûcheron", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "Minecraft", name: "Établi Fabriqué", badge: "Artisan", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "Minecraft", name: "L'Âge de Pierre", badge: "Mineur", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "Minecraft", name: "Acquisition de Matériel", badge: "Forgeron", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "Minecraft", name: "Diamants !", badge: "Chercheur d'Or", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "League Of Legends", name: "Première Partie", badge: "Invocateur", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "League Of Legends", name: "Première Élimination", badge: "Tueur", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "League Of Legends", name: "Victoire en Équipe", badge: "Champion", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "League Of Legends", name: "Dragon Vaincu", badge: "Chasseur", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "League Of Legends", name: "Nexus Détruit", badge: "Stratège", progress: 100, date: "2 Nov, 2026"),

    Trophy(gameName: "Apex Legends", name: "Premier Atterrissage", badge: "Légende", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "Apex Legends", name: "Première Élimination", badge: "Combattant", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "Apex Legends", name: "Escouade Réanimée", badge: "Équipier", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "Apex Legends", name: "Top 5 Atteint", badge: "Survivant", progress: 80, date: "19 Oct, 2026"),
    Trophy(gameName: "Apex Legends", name: "Champion de l'Arène", badge: "Champion", progress: 100, date: "9 Nov, 2026"),

    Trophy(gameName: "Elden Ring", name: "Entrée dans l'Entre-Terre", badge: "Sans-Éclat", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "Elden Ring", name: "Torrent Apprivoisé", badge: "Cavalier", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "Elden Ring", name: "Radahn Battu", badge: "Pourfendeur", progress: 60, date: "30 Sept, 2026", showInHub: true),
    Trophy(gameName: "Elden Ring", name: "Grande Rune Restaurée", badge: "Restaurateur", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "Elden Ring", name: "Porteur de Fragment", badge: "Demi-dieu", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "Life is Strange 2", name: "Début du Voyage", badge: "Frère", progress: 20, date: "1 Oct, 2026"),
    Trophy(gameName: "Life is Strange 2", name: "Premier Dessin", badge: "Artiste", progress: 40, date: "9 Oct, 2026"),
    Trophy(gameName: "Life is Strange 2", name: "Un Pouvoir Mystérieux", badge: "Éveillé", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "Life is Strange 2", name: "Une Bonne Décision", badge: "Protecteur", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "Life is Strange 2", name: "Cap sur le Mexique", badge: "Fugitif", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "Firewatch", name: "Première Tour de Guet", badge: "Garde", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "Firewatch", name: "Premier Appel Radio", badge: "Confident", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "Firewatch", name: "Carte Complétée", badge: "Randonneur", progress: 60, date: "5 Nov, 2026"),
    Trophy(gameName: "Firewatch", name: "Objets Retrouvés", badge: "Enquêteur", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "Firewatch", name: "Fin de l'Été", badge: "Rescapé", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "Detroit : Become Human", name: "Première Décision", badge: "Androïde", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "Detroit : Become Human", name: "Connor Enquête", badge: "Détective", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "Detroit : Become Human", name: "Kara Protège Alice", badge: "Protectrice", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "Detroit : Become Human", name: "Markus se Soulève", badge: "Meneur", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "Detroit : Become Human", name: "Une Fin Atteinte", badge: "Éveillé", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "Civilization VI", name: "Première Ville Fondée", badge: "Fondateur", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "Civilization VI", name: "Première Technologie", badge: "Savant", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "Civilization VI", name: "Première Merveille", badge: "Bâtisseur", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "Civilization VI", name: "Cité-État Alliée", badge: "Diplomate", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "Civilization VI", name: "Victoire Remportée", badge: "Empereur", progress: 100, date: "2 Nov, 2026"),

    Trophy(gameName: "Into the Breach", name: "Première Mission", badge: "Pilote", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "Into the Breach", name: "Bâtiments Protégés", badge: "Gardien", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "Into the Breach", name: "Première Île Sauvée", badge: "Défenseur", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "Into the Breach", name: "Nouvelle Équipe", badge: "Tacticien", progress: 80, date: "19 Oct, 2026"),
    Trophy(gameName: "Into the Breach", name: "Deux Îles Sauvées", badge: "Sauveur", progress: 100, date: "9 Nov, 2026"),

    Trophy(gameName: "Age of Empires IV", name: "Premier Village", badge: "Bâtisseur", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "Age of Empires IV", name: "Premier Âge Atteint", badge: "Chevalier", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "Age of Empires IV", name: "Premier Siège Gagné", badge: "Assiégeant", progress: 60, date: "12 Oct, 2026"),
    Trophy(gameName: "Age of Empires IV", name: "Victoire Escarmouche", badge: "Stratège", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "Age of Empires IV", name: "Campagne Terminée", badge: "Conquérant", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "Phasmophobia", name: "Première Enquête", badge: "Apprenti", progress: 20, date: "1 Oct, 2026"),
    Trophy(gameName: "Phasmophobia", name: "Fantôme Identifié", badge: "Chasseur", progress: 40, date: "9 Oct, 2026"),
    Trophy(gameName: "Phasmophobia", name: "Preuve Photographiée", badge: "Photographe", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "Phasmophobia", name: "Survivant d'une Chasse", badge: "Courageux", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "Phasmophobia", name: "Contrat Parfait", badge: "Expert", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "EA Sports FC 27", name: "Premier But", badge: "Buteur", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "EA Sports FC 27", name: "Première Victoire", badge: "Joueur", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "EA Sports FC 27", name: "Carrière Lancée", badge: "Manager", progress: 60, date: "5 Nov, 2026"),
    Trophy(gameName: "EA Sports FC 27", name: "Équipe Complétée", badge: "Capitaine", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "EA Sports FC 27", name: "Premier Titre", badge: "Champion", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "NBA 2K27", name: "Premier Panier", badge: "Rookie", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "NBA 2K27", name: "Trois Points", badge: "Tireur", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "NBA 2K27", name: "Première Victoire", badge: "Gagnant", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "NBA 2K27", name: "Double-Double", badge: "Pivot", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "NBA 2K27", name: "Carrière Lancée", badge: "Pro", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "Cities : Skylines II", name: "Première Route", badge: "Urbaniste", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "Cities : Skylines II", name: "Mille Habitants", badge: "Maire", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "Cities : Skylines II", name: "Transports en Commun", badge: "Planificateur", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "Cities : Skylines II", name: "Budget Équilibré", badge: "Trésorier", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "Cities : Skylines II", name: "Ville de 10 000 Habitants", badge: "Métropole", progress: 100, date: "2 Nov, 2026"),

    Trophy(gameName: "Call of Duty : MW3", name: "Entrée en Service", badge: "Recrue", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "Call of Duty : MW3", name: "Première Élimination", badge: "Soldat", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "Call of Duty : MW3", name: "Série de 5 Éliminations", badge: "Tireur", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "Call of Duty : MW3", name: "Un Contre Tous", badge: "Grade Élite", progress: 80, date: "18 Nov, 2026", showInHub: true),
    Trophy(gameName: "Call of Duty : MW3", name: "Mission Spéciale Réussie", badge: "Vétéran", progress: 100, date: "9 Nov, 2026"),

    Trophy(gameName: "The Forest", name: "Premier Feu", badge: "Survivant", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "The Forest", name: "Abri Construit", badge: "Bâtisseur", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "The Forest", name: "Arme Fabriquée", badge: "Artisan", progress: 60, date: "12 Oct, 2026"),
    Trophy(gameName: "The Forest", name: "Première Grotte Explorée", badge: "Spéléologue", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "The Forest", name: "Fils Retrouvé", badge: "Père Courage", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "Overwatch", name: "Premier Match", badge: "Recrue", progress: 20, date: "1 Oct, 2026", showInHub: true),
    Trophy(gameName: "Overwatch", name: "Gros Rez", badge: "Soigneur", progress: 40, date: "20 Nov, 2026"),
    Trophy(gameName: "Overwatch", name: "Carte Gagnée", badge: "Équipier", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "Overwatch", name: "Ultime Parfait", badge: "Maestro", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "Overwatch", name: "Partie Compétitive", badge: "Compétiteur", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "The Witcher 3", name: "Premier Contrat", badge: "Sorceleur", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "The Witcher 3", name: "Potion Préparée", badge: "Alchimiste", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "The Witcher 3", name: "Première Partie de Gwent", badge: "Joueur", progress: 60, date: "5 Nov, 2026"),
    Trophy(gameName: "The Witcher 3", name: "Griffon Vaincu", badge: "Chasseur", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "The Witcher 3", name: "Niveau 20 Atteint", badge: "Vétéran", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "Hollow Knight", name: "Premier Boss Vaincu", badge: "Chevalier", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "Hollow Knight", name: "Premier Banc Trouvé", badge: "Voyageur", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "Hollow Knight", name: "Cartographe Rencontré", badge: "Explorateur", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "Hollow Knight", name: "Charme Équipé", badge: "Porteur", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "Hollow Knight", name: "Faux Chevalier Vaincu", badge: "Pourfendeur", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "Resident Evil 4", name: "Arrivée au Village", badge: "Agent", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "Resident Evil 4", name: "Premier Achat au Marchand", badge: "Client", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "Resident Evil 4", name: "Mallette Organisée", badge: "Organisateur", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "Resident Evil 4", name: "Chapitre Un Terminé", badge: "Survivant", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "Resident Evil 4", name: "Ashley Sauvée", badge: "Protecteur", progress: 100, date: "2 Nov, 2026"),

    Trophy(gameName: "Portal 2", name: "Première Salle de Test", badge: "Sujet", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "Portal 2", name: "Premier Portail", badge: "Testeur", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "Portal 2", name: "Gel Répulsif", badge: "Chimiste", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "Portal 2", name: "Première Coopération", badge: "Duo", progress: 80, date: "19 Oct, 2026"),
    Trophy(gameName: "Portal 2", name: "Évasion Réussie", badge: "Survivant", progress: 100, date: "9 Nov, 2026"),

    Trophy(gameName: "Mario Kart 8 Deluxe", name: "Première Course", badge: "Pilote", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "Mario Kart 8 Deluxe", name: "Coupe Champignon", badge: "Gagnant", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "Mario Kart 8 Deluxe", name: "Dérapage Réussi", badge: "Drifteur", progress: 60, date: "12 Oct, 2026"),
    Trophy(gameName: "Mario Kart 8 Deluxe", name: "Objet Bien Utilisé", badge: "Stratège", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "Mario Kart 8 Deluxe", name: "Trois Étoiles", badge: "Champion", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "No Man's Sky", name: "Premier Décollage", badge: "Pilote", progress: 20, date: "1 Oct, 2026"),
    Trophy(gameName: "No Man's Sky", name: "Ressources Récoltées", badge: "Mineur", progress: 40, date: "9 Oct, 2026"),
    Trophy(gameName: "No Man's Sky", name: "Espèce Découverte", badge: "Découvreur", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "No Man's Sky", name: "Base Construite", badge: "Colon", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "No Man's Sky", name: "Vaisseau Amélioré", badge: "Capitaine", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "Subnautica : Below Zero", name: "Première Plongée", badge: "Plongeur", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "Subnautica : Below Zero", name: "Premier Objet Fabriqué", badge: "Bricoleur", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "Subnautica : Below Zero", name: "Base Construite", badge: "Bâtisseur", progress: 60, date: "5 Nov, 2026"),
    Trophy(gameName: "Subnautica : Below Zero", name: "Véhicule Construit", badge: "Ingénieur", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "Subnautica : Below Zero", name: "Grotte Gelée Explorée", badge: "Explorateur", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "Fall Guys", name: "Première Manche", badge: "Haricot", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "Fall Guys", name: "Première Qualification", badge: "Qualifié", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "Fall Guys", name: "Dix Manches Jouées", badge: "Sportif", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "Fall Guys", name: "Finale Atteinte", badge: "Finaliste", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "Fall Guys", name: "Première Couronne", badge: "Couronné", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "Overcooked ! All You Can Eat", name: "Première Commande", badge: "Commis", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "Overcooked ! All You Can Eat", name: "Service en Équipe", badge: "Équipier", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "Overcooked ! All You Can Eat", name: "Cuisine en Feu", badge: "Pompier", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "Overcooked ! All You Can Eat", name: "Trois Étoiles", badge: "Chef", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "Overcooked ! All You Can Eat", name: "Premier Monde Terminé", badge: "Grand Chef", progress: 100, date: "2 Nov, 2026"),

    Trophy(gameName: "Destiny 2", name: "Éveil du Gardien", badge: "Recrue", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "Destiny 2", name: "Première Patrouille", badge: "Éclaireur", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "Destiny 2", name: "Arme Exotique Obtenue", badge: "Chanceux", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "Destiny 2", name: "Sous-classe Débloquée", badge: "Spécialiste", progress: 80, date: "19 Oct, 2026"),
    Trophy(gameName: "Destiny 2", name: "Raid Clear (RON)", badge: "Raid Master", progress: 100, date: "7 Nov, 2026", showInHub: true),

    Trophy(gameName: "Kingdom Hearts", name: "Keyblade en Main", badge: "Élu", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "Kingdom Hearts", name: "Premier Monde Visité", badge: "Voyageur", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "Kingdom Hearts", name: "Première Invocation", badge: "Invocateur", progress: 60, date: "12 Oct, 2026"),
    Trophy(gameName: "Kingdom Hearts", name: "Premier Boss Vaincu", badge: "Héros", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "Kingdom Hearts", name: "Amis Retrouvés", badge: "Gardien", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "Team Fortress 2", name: "Première Élimination", badge: "Mercenaire", progress: 20, date: "1 Oct, 2026"),
    Trophy(gameName: "Team Fortress 2", name: "Première Capture", badge: "Voleur", progress: 40, date: "9 Oct, 2026"),
    Trophy(gameName: "Team Fortress 2", name: "Classe Maîtrisée", badge: "Spécialiste", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "Team Fortress 2", name: "Dix Victoires", badge: "Soldat", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "Team Fortress 2", name: "Mission Terminée", badge: "Vétéran", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "Unpacking", name: "Premier Carton", badge: "Déménageur", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "Unpacking", name: "Chambre Rangée", badge: "Rangeur", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "Unpacking", name: "Cuisine Installée", badge: "Cuistot", progress: 60, date: "5 Nov, 2026"),
    Trophy(gameName: "Unpacking", name: "Nouveau Départ", badge: "Locataire", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "Unpacking", name: "Dernier Carton Vidé", badge: "Maison Faite", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "Baba Is You", name: "Premier Niveau", badge: "Baba", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "Baba Is You", name: "Règle Réécrite", badge: "Scribe", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "Baba Is You", name: "Mur Traversé", badge: "Fantôme", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "Baba Is You", name: "Premier Monde Terminé", badge: "Logicien", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "Baba Is You", name: "Mot Détourné", badge: "Malin", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "Witchbrook", name: "Entrée à l'École", badge: "Élève", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "Witchbrook", name: "Première Potion", badge: "Apprenti", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "Witchbrook", name: "Premier Sort Lancé", badge: "Sorcier", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "Witchbrook", name: "Premier Ami", badge: "Camarade", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "Witchbrook", name: "Premier Cours Réussi", badge: "Diplômé", progress: 100, date: "2 Nov, 2026"),

    Trophy(gameName: "The Sims 4", name: "Premier Sim Créé", badge: "Créateur", progress: 20, date: "8 Sept, 2026"),
    Trophy(gameName: "The Sims 4", name: "Maison Construite", badge: "Architecte", progress: 40, date: "20 Sept, 2026"),
    Trophy(gameName: "The Sims 4", name: "Premier Emploi", badge: "Employé", progress: 60, date: "3 Oct, 2026"),
    Trophy(gameName: "The Sims 4", name: "Premier Baiser", badge: "Romantique", progress: 80, date: "19 Oct, 2026"),
    Trophy(gameName: "The Sims 4", name: "Famille Agrandie", badge: "Parent", progress: 100, date: "9 Nov, 2026"),

    Trophy(gameName: "Terraria", name: "Premier Arbre Abattu", badge: "Bûcheron", progress: 20, date: "15 Sept, 2026"),
    Trophy(gameName: "Terraria", name: "Établi Fabriqué", badge: "Artisan", progress: 40, date: "29 Sept, 2026"),
    Trophy(gameName: "Terraria", name: "Premier Filon", badge: "Mineur", progress: 60, date: "12 Oct, 2026"),
    Trophy(gameName: "Terraria", name: "Œil de Cthulhu Vaincu", badge: "Pourfendeur", progress: 80, date: "30 Oct, 2026"),
    Trophy(gameName: "Terraria", name: "Corruption Explorée", badge: "Explorateur", progress: 100, date: "18 Nov, 2026"),

    Trophy(gameName: "Don't Starve", name: "Première Journée", badge: "Survivant", progress: 20, date: "1 Oct, 2026"),
    Trophy(gameName: "Don't Starve", name: "Feu de Camp", badge: "Éclaireur", progress: 40, date: "9 Oct, 2026"),
    Trophy(gameName: "Don't Starve", name: "Machine à Science", badge: "Inventeur", progress: 60, date: "22 Oct, 2026"),
    Trophy(gameName: "Don't Starve", name: "Premier Boss Vaincu", badge: "Chasseur", progress: 80, date: "8 Nov, 2026"),
    Trophy(gameName: "Don't Starve", name: "Premier Hiver Survécu", badge: "Endurant", progress: 100, date: "27 Nov, 2026"),

    Trophy(gameName: "Loop Hero", name: "Première Boucle", badge: "Boucleur", progress: 20, date: "12 Oct, 2026"),
    Trophy(gameName: "Loop Hero", name: "Camp Amélioré", badge: "Bâtisseur", progress: 40, date: "24 Oct, 2026"),
    Trophy(gameName: "Loop Hero", name: "Premier Boss Vaincu", badge: "Guerrier", progress: 60, date: "5 Nov, 2026"),
    Trophy(gameName: "Loop Hero", name: "Nouvelle Classe Débloquée", badge: "Polyvalent", progress: 80, date: "21 Nov, 2026"),
    Trophy(gameName: "Loop Hero", name: "Dix Boucles Terminées", badge: "Héros", progress: 100, date: "4 Déc, 2026"),

    Trophy(gameName: "GRIS", name: "Premier Chapitre", badge: "Voyageuse", progress: 20, date: "5 Nov, 2026"),
    Trophy(gameName: "GRIS", name: "Première Couleur", badge: "Peintre", progress: 40, date: "12 Nov, 2026"),
    Trophy(gameName: "GRIS", name: "Première Étoile", badge: "Rêveuse", progress: 60, date: "20 Nov, 2026"),
    Trophy(gameName: "GRIS", name: "Nouvelle Compétence", badge: "Agile", progress: 80, date: "29 Nov, 2026"),
    Trophy(gameName: "GRIS", name: "Fin du Voyage", badge: "Renaissance", progress: 100, date: "7 Déc, 2026"),

    Trophy(gameName: "Return to Monkey Island", name: "Un Pirate est Né", badge: "Matelot", progress: 20, date: "3 Sept, 2026"),
    Trophy(gameName: "Return to Monkey Island", name: "Première Insulte", badge: "Escrimeur", progress: 40, date: "11 Sept, 2026"),
    Trophy(gameName: "Return to Monkey Island", name: "Objets Combinés", badge: "Bricoleur", progress: 60, date: "25 Sept, 2026"),
    Trophy(gameName: "Return to Monkey Island", name: "Nouvelle Île Visitée", badge: "Navigateur", progress: 80, date: "14 Oct, 2026"),
    Trophy(gameName: "Return to Monkey Island", name: "Chapitre Terminé", badge: "Pirate", progress: 100, date: "2 Nov, 2026")
]
