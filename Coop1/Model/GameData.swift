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
    var gamePlateforms : [Plateform]
    var gameImage : String
    var gameDescription : String
    var gameGenres : [Genre]
    var gameReleaseYear : Int
    var gameStudio : String
    var gameMood : String
    var gameMultiOrSolo : String
    var gameEstimatedTime : Int
    
    init(gameId: UUID = UUID(), gameName: String, gamePlateforms: [Plateform], gameImage: String, gameDescription: String, gameGenres: [Genre], gameReleaseYear: Int, gameStudio: String, gameMood: String, gameMultiOrSolo: String, gameEstimatedTime: Int) {
        self.gameId = gameId
        self.gameName = gameName
        self.gamePlateforms = gamePlateforms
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
