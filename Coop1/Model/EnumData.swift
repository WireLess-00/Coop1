//
//  EnumData.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import Foundation

enum Platform: String, Identifiable, CaseIterable, Codable {
    case ps5 = "PS5"
    case ps4 = "PS4"
    case xboxseries = "XboxSeries"
    case xboxone = "XboxOne"
    case nintendoswitch1 = "Nintendo Switch 1"
    case nintendoswitch2 = "Nintendo Switch 2"
    case pc = "PC"
    case mobile = "Mobile"
    
    var id: String {
        rawValue
    }
    
    var group : PlatformGroup { // propriété calculée de type PlateformGroup
        switch self { // on regarde la valeur de self et on prend le cas approprié
        case .pc: return .pc
        case .mobile: return .mobile
        case .ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .nintendoswitch2: return .console
        }
    }
}

enum PlatformGroup: String, Identifiable, CaseIterable, Codable {
    case pc = "PC"
    case console = "Console"
    case mobile = "Mobile"
    
    var id: String {
        rawValue
    }
}

enum Genre: String, Identifiable, CaseIterable, Codable {
    case adventure = "Aventure/Action"
    case narative = "Narratif"
    case rpg = "RPG"
    case cozy = "Cozy"
    case strategy = "Stratégie"
    case plateform = "Plateforme"
    case horror = "Horreur"
    case enigma = "Énigme/Réflexion"
    case sport = "Sport"
    case simulation = "Simulation/Gestion"
    case fps = "Tir"
    case partygame = "Arcade"
    case survival = "Survie"
    
    var id: String {
        rawValue
    }
}

enum Title: String, Identifiable, CaseIterable, Codable {
    case beginner = "Débutant"
    case mentor = "Mentor"
    case chill = "Chill"
    case comp = "Compétitif"
    
    var id: String {
        rawValue
    }
    
    /*
     var imageTitle: String {
     case beginner return ""
     case mentor return ""
     case chill return ""
     case comp return ""
     }
     */
}

enum Mood: String, Identifiable, CaseIterable, Codable {
    case chill = "Chill"
    case challenge = "Défi"
    case fun = "Fun"
    case immersive = "Immersion"
    
    var id: String {
        rawValue
    }
}

enum PlayMode: String, Identifiable, CaseIterable, Codable {
    case solo = "Solo"
    case multi = "Multijoueur"
    
    var id:String {
        rawValue
    }
}

enum NewsBadge: String, Identifiable, CaseIterable, Codable {
    case new = "Nouveau"
    case preorder = "Précommande"
    case update = "Mise à jour"

    var id: String { rawValue }
// Fait directe un bouton selon le badge ajouter à la nouveauté
    var defaultButtonTitle: String {
        switch self {
        case .new: return "Commander"
        case .preorder: return "Précommander"
        case .update: return "Découvrir"
        }
    }
}
