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
