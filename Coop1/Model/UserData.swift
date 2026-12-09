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
    var userGames: [Game]
    var userConnectedGame: [Game]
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
    userAvatar: "https://static.vecteezy.com/ti/vecteur-libre/p1/26310904-vecteur-de-une-colore-libellule-dessin-sur-une-vibrant-bleu-contexte-gratuit-vectoriel.jpg",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.chill],
    userEndorse: 45,
    userBio: "miaou"
)

let lulu = User(
    userMail: "lulu@mail.com",
    userPseudo: "Lulubellule",
    userPassword: "1234",
    userAvatar: "https://static.vecteezy.com/ti/vecteur-libre/p1/26310904-vecteur-de-une-colore-libellule-dessin-sur-une-vibrant-bleu-contexte-gratuit-vectoriel.jpg",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.chill],
    userEndorse: 12,
    userBio: "Joueuse chill en général, mais parfois je fait du compétitif !"
)

let marjorie = User(
    userMail: "marjorie@mail.com",
    userPseudo: "marjorie",
    userPassword: "1234",
    userAvatar: "https://static.vecteezy.com/ti/vecteur-libre/p1/26310904-vecteur-de-une-colore-libellule-dessin-sur-une-vibrant-bleu-contexte-gratuit-vectoriel.jpg",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.mentor],
    userEndorse: 89,
    userBio: "meow"
)

let ben = User(
    userMail: "ben@mail.com",
    userPseudo: "ben",
    userPassword: "1234",
    userAvatar: "https://static.vecteezy.com/ti/vecteur-libre/p1/26310904-vecteur-de-une-colore-libellule-dessin-sur-une-vibrant-bleu-contexte-gratuit-vectoriel.jpg",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.comp],
    userEndorse: -5,
    userBio: "Hacker et cheater pro"
)

//Users pour remplir mes salons
let yves = User(
    userMail: "yves@mail.com",
    userPseudo: "Yves",
    userPassword: "1234",
    userAvatar: "https://api.dicebear.com/9.x/adventurer/png?seed=Yves",
    userIsConnected: false,
    userGames: [],
    userConnectedGame: [],
    userFriends: [],
    userTitle: [.comp],
    userEndorse: 25,
    userBio: "J'aime jouer en équipe et relever des défis !"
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
    userEndorse: 48,
    userBio: "Toujours partante pour une petite session chill."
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
    userEndorse: 89,
    userBio: "J'aime aider les autres et partager mes astuces."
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
    userEndorse: 12,
    userBio: "Je joue avant tout pour passer un bon moment !"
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
    userBio: "Compétitive dans l'âme, je ne lâche jamais !"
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
    userTitle: [.comp],
    userEndorse: -15,
    userBio: "Je joue à ma façon, sans trop me prendre la tête."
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
    userTitle: [.mentor],
    userEndorse: 67,
    userBio: "J'adore découvrir de nouveaux jeux et rencontrer du monde."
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
    userBio: "Un joueur tranquille qui aime discuter pendant les parties."
)
