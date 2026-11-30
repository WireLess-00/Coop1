//
//  EnumData.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import Foundation

enum Plateform: String, Identifiable, CaseIterable, Codable {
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
}

enum Genre: String, Identifiable, CaseIterable, Codable {
    case adventure = "Aventure/Action"
    case narative = "NArratif"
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
