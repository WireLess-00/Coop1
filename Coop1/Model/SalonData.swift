//
//  SalonData.swift
//  Coop1
//
//  Created by Apprenant 29 on 02/12/2026.
//

import SwiftUI
import SwiftData

@Model
final class Salon: Identifiable {
    var salonID = UUID()
    var salonName: String
    var salonLanguage: String
    var salonMood: String
    var salonMaxPlayers: Int
    var salonUsers: [User]
    var salonGame: Game
    
    init (
        salonName: String,
        salonLanguage: String,
        salonMood: String,
        salonMaxPlayers: Int,
        salonUsers: [User],
        salonGame: Game
    ){
        self.salonName = salonName
        self.salonLanguage = salonLanguage
        self.salonMood = salonMood
        self.salonMaxPlayers = salonMaxPlayers
        self.salonUsers = salonUsers
        self.salonGame = salonGame
    }
    
    //variable calculée nombre de places restantes
    var placesDisponibles: Int {
        max(0, salonMaxPlayers - salonUsers.count)
        //on évite les nombres négatifs
    }
    
    //variable calculée pour la disponibilité de notre salon
    var isOpen: Bool {
        !salonUsers.isEmpty && placesDisponibles > 0
        //le salon est open si et seulement si le salon n'est pas vide (pas possible faut bien que qqn l'ait créer) et qu'il reste de la place
    }
}
