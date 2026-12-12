//
//  UserData.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import Foundation
import SwiftData

@Model
final class User: Identifiable {
    var userId = UUID()
    var userMail: String
    var userPseudo: String
    var userPassword: String
    var userAvatar: String
    var userIsConnected: Bool
    
    @Relationship(deleteRule: .nullify)
    var userGames: [Game]
    
    @Relationship(deleteRule: .nullify)
    var userConnectedGame: [Game]
    
    @Relationship(deleteRule: .nullify, inverse: nil)
    var userFriends: [User]
    
    var userTitle: [Title]
    var userEndorse: Int
    var userBio: String
    
    init(userMail: String, userPseudo: String, userPassword: String, userAvatar: String, userIsConnected: Bool, userGames: [Game], userConnectedGame: [Game] = [], userFriends: [User], userTitle: [Title], userEndorse: Int, userBio: String) {
        self.userMail = userMail
        self.userPseudo = userPseudo
        self.userPassword = userPassword
        self.userAvatar = userAvatar
        self.userIsConnected = userIsConnected
        self.userGames = userGames
        self.userConnectedGame = userConnectedGame
        self.userFriends = userFriends
        self.userTitle = userTitle
        self.userEndorse = userEndorse
        self.userBio = userBio
    }
}

let audrey = User(
    userMail: "audrey@mail.com",
    userPseudo: "audrey",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Audrey",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.chill, .mentor],
    userEndorse: 45,
    userBio: "Soirées co-op du jeudi soir et conseils sur les jeux d'aventure. Micro ok !"
)

let lulu = User(
    userMail: "lulu@mail.com",
    userPseudo: "Lulubellule",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Lulubellule",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.chill],
    userEndorse: 18,
    userBio: "Joueuse chill en général, mais parfois je fais du compétitif quand l'équipe est chaude !"
)

let marjorie = User(
    userMail: "marjorie@mail.com",
    userPseudo: "marjorie",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Marjorie",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.mentor],
    userEndorse: 89,
    userBio: "Toujours partante pour guider les débutants et expliquer les mécaniques sans prise de tête."
)

let ben = User(
    userMail: "ben@mail.com",
    userPseudo: "ben",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Ben",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.comp],
    userEndorse: -5,
    userBio: "Tryharder assumé le week-end, parfois un peu trop impulsif en vocal."
)

// Users pour remplir mes salons
let yves = User(
    userMail: "yves@mail.com",
    userPseudo: "Yves",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Yves",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.comp, .mentor],
    userEndorse: 34,
    userBio: "J'aime jouer en équipe, faire des callouts propres et relever des défis !"
)

let maiwenn = User(
    userMail: "maiwenn@mail.com",
    userPseudo: "Maiwenn",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Maiwenn",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.chill],
    userEndorse: 52,
    userBio: "Toujours partante pour une petite session chill après le boulot."
)

let claudine = User(
    userMail: "claudine@mail.com",
    userPseudo: "Claudine",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Claudine",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.mentor],
    userEndorse: 94,
    userBio: "J'aime aider les autres, partager mes astuces et lancer des parties accueillantes."
)

let aleesha = User(
    userMail: "aleesha@mail.com",
    userPseudo: "Aleesha",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Aleesha",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.chill],
    userEndorse: 21,
    userBio: "Je joue avant tout pour rigoler et passer un bon moment en vocal !"
)

let aya = User(
    userMail: "aya@mail.com",
    userPseudo: "Aya",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Aya",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.comp],
    userEndorse: -8,
    userBio: "Compétitive dans l'âme, je ne lâche jamais une game avant la fin !"
)

let litan = User(
    userMail: "litan@mail.com",
    userPseudo: "Litan",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Litan",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.chill, .comp],
    userEndorse: -15,
    userBio: "Je joue à ma façon, souvent tard le soir, sans trop me prendre la tête."
)

let jose = User(
    userMail: "jose@mail.com",
    userPseudo: "José",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Jose",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.mentor, .chill],
    userEndorse: 73,
    userBio: "J'adore découvrir de nouveaux jeux indé et rencontrer du monde en co-op."
)

let alex = User(
    userMail: "alex2@mail.com",
    userPseudo: "Alex",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Alex2",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.chill],
    userEndorse: -3,
    userBio: "Un joueur tranquille qui aime discuter pendant les parties et explorer."
)

@MainActor
func addUsers(context: ModelContext) {
    let allUsers = [
        audrey, lulu, marjorie, ben,
        yves, maiwenn, claudine, aleesha,
        aya, litan, jose, alex
    ]

    var dbUsers = (try? context.fetch(FetchDescriptor<User>())) ?? []
    if dbUsers.isEmpty {
        for user in allUsers {
            context.insert(user)
        }
        try? context.save()
        dbUsers = (try? context.fetch(FetchDescriptor<User>())) ?? allUsers
    }

    let usersByMail: [String: User] = Dictionary(
        dbUsers.map { ($0.userMail.lowercased(), $0) },
        uniquingKeysWith: { first, _ in first }
    )

    func user(for mail: String) -> User? {
        usersByMail[mail.lowercased()]
    }

    func setFriends(_ mails: [String], for ownerMail: String) {
            guard let owner = user(for: ownerMail) else { return }
            owner.userFriends = mails.compactMap { user(for: $0) }
        }

    // Réseau d'amis
    setFriends(["lulu@mail.com", "marjorie@mail.com", "maiwenn@mail.com", "jose@mail.com"], for: "audrey@mail.com")
    setFriends(["audrey@mail.com", "marjorie@mail.com", "aleesha@mail.com", "alex2@mail.com"], for: "lulu@mail.com")
    setFriends(["audrey@mail.com", "lulu@mail.com", "claudine@mail.com", "jose@mail.com"], for: "marjorie@mail.com")
    setFriends(["yves@mail.com", "aya@mail.com", "litan@mail.com"], for: "ben@mail.com")
    setFriends(["ben@mail.com", "aya@mail.com", "jose@mail.com"], for: "yves@mail.com")
    setFriends(["audrey@mail.com", "claudine@mail.com", "aleesha@mail.com"], for: "maiwenn@mail.com")
    setFriends(["marjorie@mail.com", "maiwenn@mail.com", "jose@mail.com"], for: "claudine@mail.com")
    setFriends(["lulu@mail.com", "maiwenn@mail.com", "alex2@mail.com"], for: "aleesha@mail.com")
    setFriends(["ben@mail.com", "yves@mail.com", "litan@mail.com"], for: "aya@mail.com")
    setFriends(["ben@mail.com", "aya@mail.com", "alex2@mail.com"], for: "litan@mail.com")
    setFriends(["audrey@mail.com", "marjorie@mail.com", "claudine@mail.com", "yves@mail.com"], for: "jose@mail.com")
    setFriends(["lulu@mail.com", "aleesha@mail.com", "litan@mail.com"], for: "alex2@mail.com")

    // Jeux choisis parmi tes 55 jeux (recherche souple par mot-clé)
    let allGames = (try? context.fetch(FetchDescriptor<Game>())) ?? []

    func findGame(_ keyword: String) -> Game? {
            allGames.first { $0.gameName.localizedCaseInsensitiveContains(keyword) }
        }

    func setGames(_ keywords: [String], connectedGame: String, for ownerMail: String) {
        guard let owner = user(for: ownerMail) else { return }
        owner.userGames = keywords.compactMap { findGame($0) }
        if let connected = findGame(connectedGame) {
            owner.userConnectedGame = [connected]
        }
    }

    setGames(["Minecraft", "Portal 2", "Zelda", "Firewatch"], connectedGame: "Portal 2", for: "audrey@mail.com")
    setGames(["Alien : Isolation", "Baldur's Gate 3", "Apex Legends", "Clair Obscur: Expedition 33", "Mario Kart 8 Deluxe", "Minecraft", "Rocket League"], connectedGame: "Stardew Valley", for: "lulu@mail.com")
    setGames(["Baldur's Gate 3", "Portal 2", "Witcher 3", "Spiritfarer"], connectedGame: "Baldur's Gate 3", for: "marjorie@mail.com")
    setGames(["Call of Duty", "Apex Legends", "Rocket League", "Team Fortress 2"], connectedGame: "Apex Legends", for: "ben@mail.com")
    setGames(["Overwatch", "Rocket League", "Age of Empires", "Civilization VI"], connectedGame: "Overwatch", for: "yves@mail.com")
    setGames(["Minecraft", "Stardew Valley", "Sims 4", "GRIS"], connectedGame: "Minecraft", for: "maiwenn@mail.com")
    setGames(["Baldur's Gate 3", "Portal 2", "Clair Obscur", "Kingdom Hearts"], connectedGame: "Portal 2", for: "claudine@mail.com")
    setGames(["Overcooked", "Fall Guys", "Mario Kart 8", "Mario Bros. Wonder"], connectedGame: "Overcooked", for: "aleesha@mail.com")
    setGames(["Apex Legends", "Overwatch", "League Of Legends", "Destiny 2"], connectedGame: "Apex Legends", for: "aya@mail.com")
    setGames(["Valheim", "The Forest", "Phasmophobia", "Elden Ring"], connectedGame: "Phasmophobia", for: "litan@mail.com")
    setGames(["Outer Wilds", "Hollow Knight", "Hades II", "Monkey Island"], connectedGame: "Outer Wilds", for: "jose@mail.com")
    setGames(["Minecraft", "Terraria", "No Man's Sky", "Don't Starve"], connectedGame: "Terraria", for: "alex2@mail.com")

    try? context.save()
}
