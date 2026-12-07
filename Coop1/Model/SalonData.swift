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
    //participants du salon
    var salonUsers: [User]
    //créateur du salon
    var salonCreator: User
    //jeu associé au salon
    var salonGame: Game
    
    init (
        salonName: String,
        salonLanguage: String,
        salonMood: String,
        salonMaxPlayers: Int,
        salonUsers: [User],
        salonCreator: User,
        salonGame: Game
    ){
        self.salonName = salonName
        self.salonLanguage = salonLanguage
        self.salonMood = salonMood
        self.salonMaxPlayers = salonMaxPlayers
        self.salonUsers = salonUsers
        self.salonCreator = salonCreator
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

//fonction création de salon instance d'exemple

func addSalons(context: ModelContext) {

    // Récupérer les jeux
    let jeux = (try? context.fetch(FetchDescriptor<Game>())) ?? []

    // Récupérer les utilisateurs
    let users = (try? context.fetch(FetchDescriptor<User>())) ?? []

    // Vérifier si des salons existent déjà
    let salonsExistants = (try? context.fetch(FetchDescriptor<Salon>())) ?? []

    if !salonsExistants.isEmpty {
        return
    }

    // Récupérer les jeux et utilisateurs nécessaires
    if let minecraft = jeux.first(where: { $0.gameName == "Minecraft" }),
       let overwatch = jeux.first(where: { $0.gameName == "Overwatch 2" }),
       let stardew = jeux.first(where: { $0.gameName == "Stardew Valley" }),
       let lulu = users.first(where: { $0.userPseudo == "Lulubellule" }),
       let audrey = users.first(where: { $0.userPseudo == "audrey" }),
       let marjorie = users.first(where: { $0.userPseudo == "marjorie" }) {

        // Création des salons
        let salon1 = Salon(
            salonName: "Vient papoter de nos crush :)",
            salonLanguage: "Français",
            salonMood: "Chill",
            salonMaxPlayers: 8,
            salonUsers: [marjorie],
            salonCreator: marjorie,
            salonGame: stardew
        )

        let salon2 = Salon(
            salonName: "Hardcore more cause we are stronger",
            salonLanguage: "English",
            salonMood: "Défi",
            salonMaxPlayers: 2,
            salonUsers: [audrey],
            salonCreator: audrey,
            salonGame: minecraft
        )

        let salon3 = Salon(
            salonName: "Emeraude/Diams player",
            salonLanguage: "Français",
            salonMood: "Compétitif",
            salonMaxPlayers: 5,
            salonUsers: [lulu],
            salonCreator: lulu,
            salonGame: overwatch
        )

        // Insertion des salons
        context.insert(salon1)
        context.insert(salon2)
        context.insert(salon3)

        // Sauvegarde
        _ = try? context.save()

        print("Salons enregistrés")

    } else {
        print("Impossible de créer les salons : jeux ou utilisateurs manquants")
    }
}
