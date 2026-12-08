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
    
    //Participants du salon
    var salonUsers: [User]
    
    //Créateur du salon
    var salonCreator: User
    
    //Jeu associé au salon
    var salonGame: Game
    
    //Stockage des id des users dans chaque salon sinon probleme de multi salon
    var salonUserIDs: [UUID] = []
    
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
        
        // Initialisation des identifiants des participants
        self.salonUserIDs = salonUsers.map { $0.userId }
    }
    
    //Variable calculée nombre de places restantes
    var placesDisponibles: Int {
        max(0, salonMaxPlayers - salonUserIDs.count)
        //on évite les nombres négatifs
    }
    
    //Variable calculée pour la disponibilité de notre salon
    var isOpen: Bool {
        !salonUsers.isEmpty && placesDisponibles > 0
        //le salon est open si et seulement si le salon n'est pas vide (pas possible faut bien que qqn l'ait créer) et qu'il reste de la place
    }
}

func addSalons(context: ModelContext) {

    // Récupérer les jeux
    let jeux = (try? context.fetch(FetchDescriptor<Game>())) ?? []

    // Récupérer les utilisateurs
    let users = (try? context.fetch(FetchDescriptor<User>())) ?? []

    // Vérifier si des salons existent déjà
    let salonsExistants = (try? context.fetch(FetchDescriptor<Salon>())) ?? []

    guard salonsExistants.isEmpty else {
        print("Les salons existent déjà")
        return
    }

    // Récupérer les jeux nécessaires
    guard
        let overwatch = jeux.first(where: { $0.gameName == "Overwatch" }),
        let stardew = jeux.first(where: { $0.gameName == "Stardew Valley" })
    else {
        print("Erreur : jeu manquant")
        return
    }

    // Récupérer les utilisateurs nécessaires
    guard
        let lulu = users.first(where: { $0.userPseudo == "Lulubellule" }),
        let audrey = users.first(where: { $0.userPseudo == "audrey" }),
        let marjorie = users.first(where: { $0.userPseudo == "marjorie" }),
        let ben = users.first(where: { $0.userPseudo == "ben" })
    else {
        print("Erreur : utilisateur manquant")
        print("Utilisateurs trouvés :", users.map { $0.userPseudo })
        return
    }

    // Création du premier salon
    let salon1 = Salon(
        salonName: "Let's talk about our crushes :)",
        salonLanguage: "Anglais",
        salonMood: "Chill",
        salonMaxPlayers: 8,
        salonUsers: [ben],
        salonCreator: ben,
        salonGame: stardew
    )

    // Création du deuxième salon
    let salon3 = Salon(
        salonName: "Emeraude/Diams player",
        salonLanguage: "Français",
        salonMood: "Compétitif",
        salonMaxPlayers: 5,
        salonUsers: [lulu, audrey, marjorie],
        salonCreator: lulu,
        salonGame: overwatch
    )

    // Les UUID sont déjà initialisés dans l'init de Salon
    // grâce à salonUsers.map { $0.userId }

    context.insert(salon1)
    context.insert(salon3)

    // Sauvegarde
    do {
        try context.save()

        print("SALONS ENREGISTRÉS :",
              (try? context.fetch(FetchDescriptor<Salon>()))?.count ?? 0)

        print("JOUEURS SALON 1 :", salon1.salonUserIDs)
        print("JOUEURS SALON 2 :", salon3.salonUserIDs)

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
    
    //Initialisation de la liste des identifiants
    newSalon.salonUserIDs = [salonCreator.userId]
    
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

func joinSalon(
    salon: Salon,
    utilisateur: User,
    context: ModelContext
) {

    guard !salon.salonUserIDs.contains(utilisateur.userId) else {
        print("Utilisateur déjà présent")
        return
    }

    guard salon.placesDisponibles > 0 else {
        print("Salon complet")
        return
    }

    salon.salonUserIDs.append(utilisateur.userId)

    do {
        try context.save()
        print("Utilisateur ajouté :", utilisateur.userPseudo)
    } catch {
        print("Erreur :", error)
    }
}

func leaveSalon(
    salon: Salon,
    utilisateur: User,
    context: ModelContext
) {

    salon.salonUserIDs.removeAll {
        $0 == utilisateur.userId
    }

    do {
        try context.save()
        print("Utilisateur retiré :", utilisateur.userPseudo)
    } catch {
        print("Erreur :", error)
    }
}
