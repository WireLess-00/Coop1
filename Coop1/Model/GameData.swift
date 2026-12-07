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
        gameLogo: "",
        gameDescription: "Jeu de tir en équipe rapide.",
        gameGenres: [.fps],
        gameReleaseYear: 2022,
        gameStudio: "Blizzard Entertainment",
        gameMood: [.challenge, .fun],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 45,
        gameRating: 30
    )

    let stardewValley = Game(
        gameName: "Stardew Valley",
        gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
        gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coa93h.jpg",
        gameLogo: "",
        gameDescription: "Gestion de ferme paisible, pêche, exploration de mines et vie de village.",
        gameGenres: [.rpg, .adventure],
        gameReleaseYear: 2016,
        gameStudio: "ConcernedApe",
        gameMood: [.fun, .immersive],
        gameMultiOrSolo: [.solo, .multi],
        gameEstimatedTime: 30,
        gameRating: 30
        )
        ]
    
    // Insère chaque jeu créé dans le contexte SwiftData
      for game in initialGames {
          contextgame.insert(game)
      }

      // Enregistre dans Swift Data
      try? contextgame.save()
}
