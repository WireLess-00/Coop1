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
    var gameImage : String
    var gameDescription : String
    var gameGenres : [Genre]
    var gameReleaseYear : Int
    var gameStudio : String
    var gameMood : [Mood]
    var gameMultiOrSolo : [PlayMode]
    var gameEstimatedTime : Int // durée moyenne d'une session de jeu
    
    init(gameId: UUID = UUID(), gameName: String, gamePlatforms: [Platform], gameImage: String, gameDescription: String, gameGenres: [Genre], gameReleaseYear: Int, gameStudio: String, gameMood: [Mood], gameMultiOrSolo: [PlayMode], gameEstimatedTime: Int) {
        self.gameId = gameId
        self.gameName = gameName
        self.gamePlatforms = gamePlatforms
        self.gameImage = gameImage
        self.gameDescription = gameDescription
        self.gameGenres = gameGenres
        self.gameReleaseYear = gameReleaseYear
        self.gameStudio = gameStudio
        self.gameMood = gameMood
        self.gameMultiOrSolo = gameMultiOrSolo
        self.gameEstimatedTime = gameEstimatedTime
    }
}
