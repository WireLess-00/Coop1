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
        placesDisponibles > 0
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
        let stardew = jeux.first(where: { $0.gameName == "Stardew Valley" }),
        let minecraft = jeux.first(where: { $0.gameName == "Minecraft" }),
            let lol = jeux.first(where: { $0.gameName == "League Of Legends" }),
        let rocket = jeux.first(where: { $0.gameName == "Rocket League" }),
        let phasmo = jeux.first(where: { $0.gameName == "Phasmophobia" }),
        let baldurs = jeux.first(where: { $0.gameName == "Baldur's Gate 3" }),
        let mario = jeux.first(where: { $0.gameName == "Mario Kart 8 Deluxe" })
    else {
        print("Erreur : jeu manquant")
        return
    }

    // Récupérer les utilisateurs nécessaires
    guard
        let lulu = users.first(where: { $0.userPseudo == "Lulubellule" }),
        let audrey = users.first(where: { $0.userPseudo == "audrey" }),
        let marjorie = users.first(where: { $0.userPseudo == "marjorie" }),
        let ben = users.first(where: { $0.userPseudo == "ben" }),
        
        let yves = users.first(where: { $0.userPseudo == "Yves" }),
        let maiwenn = users.first(where: { $0.userPseudo == "Maiwenn" }),
        let claudine = users.first(where: { $0.userPseudo == "Claudine" }),
        let aleesha = users.first(where: { $0.userPseudo == "Aleesha" }),
        let aya = users.first(where: { $0.userPseudo == "Aya" }),
        let litan = users.first(where: { $0.userPseudo == "Litan" }),
        let jose = users.first(where: { $0.userPseudo == "José" }),
        let alex = users.first(where: { $0.userPseudo == "Alex" })
            
    else {
        print("Erreur : utilisateur manquant")
        print("Utilisateurs trouvés :", users.map { $0.userPseudo })
        return
    }

    // Création des salons
    let salon1 = Salon(
        salonName: "Let's talk about our crushes :)",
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
    
    let salon4 = Salon(
        salonName: "Chill farm 🌻",
        salonLanguage: "Français",
        salonMood: "Chill",
        salonMaxPlayers: 4,
        salonUsers: [audrey, maiwenn],
        salonCreator: audrey,
        salonGame: stardew
    )
    
    let salon5 = Salon(
        salonName: "Let's build together!",
        salonLanguage: "Anglais",
        salonMood: "Chill",
        salonMaxPlayers: 8,
        salonUsers: [ben, alex],
        salonCreator: ben,
        salonGame: minecraft
    )
    
    let salon6 = Salon(
        salonName: "Need a duo 🎮",
        salonLanguage: "Français",
        salonMood: "Compétitif",
        salonMaxPlayers: 2,
        salonUsers: [litan],
        salonCreator: litan,
        salonGame: lol
    )
    
    let salon7 = Salon(
        salonName: "Rocket League team",
        salonLanguage: "Français",
        salonMood: "Compétitif",
        salonMaxPlayers: 5,
        salonUsers: [yves, aya, jose],
        salonCreator: yves,
        salonGame: rocket
    )
    
    let salon8 = Salon(
        salonName: "Phasmo hunters 👻",
        salonLanguage: "Anglais",
        salonMood: "Fun",
        salonMaxPlayers: 4,
        salonUsers: [claudine, aleesha],
        salonCreator: claudine,
        salonGame: phasmo
    )
    
    let salon9 = Salon(
        salonName: "Adventure time ✨",
        salonLanguage: "Anglais",
        salonMood: "Immersif",
        salonMaxPlayers: 4,
        salonUsers: [marjorie, jose],
        salonCreator: marjorie,
        salonGame: baldurs
    )
    
    let salon10 = Salon(
        salonName: "Mario Kart evening 🏎️",
        salonLanguage: "Français",
        salonMood: "Fun",
        salonMaxPlayers: 8,
        salonUsers: [audrey, lulu, maiwenn, aleesha, ben],
        salonCreator: audrey,
        salonGame: mario
    )
    
    let salon11 = Salon(
        salonName: "Overwatch chill session",
        salonLanguage: "Anglais",
        salonMood: "Chill",
        salonMaxPlayers: 5,
        salonUsers: [aya],
        salonCreator: aya,
        salonGame: overwatch
    )
    
    let salon12 = Salon(
        salonName: "Stardew friends 🌱",
        salonLanguage: "Français",
        salonMood: "Chill",
        salonMaxPlayers: 4,
        salonUsers: [yves, alex, claudine],
        salonCreator: yves,
        salonGame: stardew
    )
    
    // Les UUID sont déjà initialisés dans l'init de Salon
    // grâce à salonUsers.map { $0.userId }

    context.insert(salon1)
    context.insert(salon3)
    context.insert(salon4)
    context.insert(salon5)
    context.insert(salon6)
    context.insert(salon7)
    context.insert(salon8)
    context.insert(salon9)
    context.insert(salon10)
    context.insert(salon11)
    context.insert(salon12)
    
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

    //Retire le joueur du salon
    salon.salonUserIDs.removeAll {
        $0 == utilisateur.userId
    }
    
    //Vérifie sir le salon est vide
    if salon.salonUserIDs.isEmpty {
        
        //Si le salon est vide on le supprime définitivement de swiftData
        context.delete(salon)
        
    } else {
        
        print("Utilisateur retiré:", utilisateur.userPseudo)
        
    }

    do {
        try context.save()
        print("Utilisateur retiré :", utilisateur.userPseudo)
    } catch {
        print("Erreur :", error)
    }
}
