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
    
    //Variable calculée nombre de places restantes
    var placesDisponibles: Int {
        max(0, salonMaxPlayers - salonUsers.count)
        //on évite les nombres négatifs
    }
    
    //Variable calculée pour la disponibilité de notre salon
    var isOpen: Bool {
        !salonUsers.isEmpty && placesDisponibles > 0
        //le salon est open si et seulement si le salon n'est pas vide (pas possible faut bien que qqn l'ait créer) et qu'il reste de la place
    }
}

//Création des salons de démonstrations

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
    guard let overwatch = jeux.first(where: { $0.gameName == "Overwatch 2" }),
       let stardew = jeux.first(where: { $0.gameName == "Stardew Valley" }),
       
       let lulu = users.first(where: { $0.userPseudo == "Lulubellule" }),
       let audrey = users.first(where: { $0.userPseudo == "audrey" }),
       let marjorie = users.first(where: { $0.userPseudo == "marjorie" })
            else {
        print("Erreur: il manque un jeu ou un utilisateur")
        return
    }
        
        // Création des salons
        let salon1 = Salon(
            salonName: "Vient papoter de nos crush :)",
            salonLanguage: "Anglais",
            salonMood: "Chill",
            salonMaxPlayers: 8,
            salonUsers: [ben],
            salonCreator: ben,
            salonGame: stardew
        )
        
        let salon3 = Salon(
            salonName: "Emeraude/Diams player",
            salonLanguage: "Français",
            salonMood: "Compétitif",
            salonMaxPlayers: 5,
            salonUsers: [lulu, audrey, marjorie],
            salonCreator: lulu,
            salonGame: overwatch
        )
        
        // Insertion des salons
        context.insert(salon1)
        context.insert(salon3)
        
        // Sauvegarde
    do {
            try context.save()
            print("SALONS ENREGISTRÉS :",
                  (try? context.fetch(FetchDescriptor<Salon>()))?.count ?? 0)
        } catch {
            print("ERREUR DE SAUVEGARDE :", error)
        }
}

//Func pour la création d'un salon par un utilisateur

func creerSalon (
    salonName: String,
    salonLanguage: String,
    salonMood: String,
    salonMaxPlayers: Int,
    salonCreator: User,
    salonGame: Game,
    context: ModelContext
) -> Salon? {
    
    //Création d'une instance de salon
    let newSalon = Salon(salonName: salonName, salonLanguage: salonLanguage, salonMood: salonMood, salonMaxPlayers: salonMaxPlayers, salonUsers: [salonCreator], salonCreator: salonCreator, salonGame: salonGame)
    
    //Insertion swiftdata
    context.insert(newSalon)
    
    //Sauvegarde
    do {
        try context.save()
        return newSalon
    } catch {
        print("Erreur: \(error)")
        context.delete(newSalon)
        return nil
    }
}

//Func pour rejoindre un salon qui existe déjà

func joinSalon(
    
    salon: Salon,
    utilisateur: User,
    context: ModelContext
) {
    // Vérifie que l'utilisateur n'est pas déjà dans le salon
    if salon.salonUsers.contains(where: { $0.userId == utilisateur.userId }) {
        return
    }

    // Vérifie qu'il reste de la place
    if salon.placesDisponibles <= 0 {
        return
    }

    // Ajoute l'utilisateur à la liste des participants
    salon.salonUsers.append(utilisateur)

    // Sauvegarde les modifications dans SwiftData
    try? context.save()
}
