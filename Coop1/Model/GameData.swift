//
//  GameData.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import Foundation
import SwiftData

@Model
final class Game: Identifiable {
    var gameId = UUID()
    var gameName : String
    var gamePlatforms : [Platform]
    var gameImage : URL?
    var gameLogo : URL?
    var gameDescription : String
    var gameGenres : [Genre]
    var gameReleaseYear : Int
    var gameStudio : String
    var gameMood : [Mood]
    var gameMultiOrSolo : [PlayMode]
    var gameEstimatedTime : Int // durée moyenne d'une session de jeu
    var gameRating : Int
    
    init(gameId: UUID = UUID(), gameName: String, gamePlatforms: [Platform], gameImage: String, gameLogo: String, gameDescription: String, gameGenres: [Genre], gameReleaseYear: Int, gameStudio: String, gameMood: [Mood], gameMultiOrSolo: [PlayMode], gameEstimatedTime: Int, gameRating: Int) {
        self.gameId = gameId
        self.gameName = gameName
        self.gamePlatforms = gamePlatforms
        self.gameImage = URL(string: gameImage)
        self.gameLogo = URL(string: gameLogo)
        self.gameDescription = gameDescription
        self.gameGenres = gameGenres
        self.gameReleaseYear = gameReleaseYear
        self.gameStudio = gameStudio
        self.gameMood = gameMood
        self.gameMultiOrSolo = gameMultiOrSolo
        self.gameEstimatedTime = gameEstimatedTime
        self.gameRating = gameRating
    }
}

// Fonction pour ajouter nos jeux de base dans la base de données SwiftData
func addGames(contextgame: ModelContext) {
    // On va chercher tous les jeux déjà enregistrés dans SwiftData, si pas trouvé, rend un tab vide
    let existingGames = (try? contextgame.fetch(FetchDescriptor<Game>())) ?? []
    // Si la liste n'est pas vide, ça veut dire que les jeux sont déjà là : on s'arrête pour éviter les doublons
    if !existingGames.isEmpty {
        return
    }

    let overwatch = Game(
        gameName: "Overwatch 2",
        gamePlatforms: [.ps5, .pc],
        gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6y2d.jpg",
        gameLogo: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png",
        gameDescription: "Jeu de tir en équipe rapide.",
        gameGenres: [.fps],
        gameReleaseYear: 2022,
        gameStudio: "Blizzard Entertainment",
        gameMood: [.challenge, .fun],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 20,
        gameRating: 8
    )

    let stardewValley = Game(
        gameName: "Stardew Valley",
        gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
        gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coa93h.jpg",
        gameLogo: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png",
        gameDescription: "Gestion de ferme paisible, pêche, exploration de mines et vie de village.",
        gameGenres: [.rpg, .adventure, .cozy, .simulation],
        gameReleaseYear: 2016,
        gameStudio: "ConcernedApe",
        gameMood: [.fun, .immersive, .chill],
        gameMultiOrSolo: [.solo, .multi],
        gameEstimatedTime: 90,
        gameRating: 9
        )

    let rocketLeague = Game(
        gameName: "Rocket League",
        gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
        gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocyri.jpg",
        gameLogo: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png",
        gameDescription: "Matches de football arcade ultra-rapides au volant de voitures propulsées.",
        gameGenres: [.partygame, .sport],
        gameReleaseYear: 2015,
        gameStudio: "Psyonix",
        gameMood: [.fun, .challenge],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 15,
        gameRating: 7
        )
    
    let minecraft = Game(
        gameName: "Minecraft",
        gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
        gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8fu7.jpg",
        gameLogo: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png",
        gameDescription: "Jeu bac à sable de construction et de survie dans un monde entièrement composé de blocs.",
        gameGenres: [.adventure, .survival],
        gameReleaseYear: 2011,
        gameStudio: "Mojang Studios",
        gameMood: [.fun, .chill],
        gameMultiOrSolo: [.solo, .multi],
        gameEstimatedTime: 90,
        gameRating: 8
    )
    // On insère chaque jeu créé dans le contexte SwiftData
    contextgame.insert(overwatch)
    contextgame.insert(stardewValley)
    contextgame.insert(rocketLeague)
    contextgame.insert(minecraft)
    
    try? contextgame.save()
}
