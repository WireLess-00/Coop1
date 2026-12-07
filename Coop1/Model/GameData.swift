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
    
    // Liste 50 jeux
    let initialGames: [Game] = [
        Game(
            gameName: "GTA6",
            gamePlatforms: [.ps5, .xboxseries],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocv1v.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6w51.jpg",
            gameDescription: "Explorez l'État ensoleillé de Leonida et les rues vibrantes de Vice City dans un monde ouvert plus vivant que jamais. Entre braquages audacieux, courses-poursuites effrénées et liberté totale, tracez votre propre chemin dans la ville.",
            gameGenres: [.adventure],
            gameReleaseYear: 2026,
            gameStudio: "Rockstar Games",
            gameMood: [.immersive, .fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 10
        ),
        Game(
            gameName: "Baldur's Gate 3",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co670h.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3n2t.jpg",
            gameDescription: "Rassemblez votre groupe d'aventuriers dans les Royaumes Oubliés et vivez une épopée RPG d'une liberté rare. Chaque dialogue, jet de dé et combat tactique ouvre des possibilités inattendues, en solo comme en coopération.",
            gameGenres: [.rpg, .narative],
            gameReleaseYear: 2023,
            gameStudio: "Larian Studios",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 9
        ),
        Game(
            gameName: "Zelda: Tears of the Kingdom",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co5vmg.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3m45.jpg",
            gameDescription: "Explorez les terres d'Hyrule, les îles flottant dans les cieux et les mystérieuses profondeurs souterraines. Grâce à vos nouveaux pouvoirs, assemblez vos propres véhicules et trouvez des solutions créatives à chaque obstacle.",
            gameGenres: [.adventure, .enigma],
            gameReleaseYear: 2023,
            gameStudio: "Nintendo",
            gameMood: [.immersive, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 90,
            gameRating: 9
        ),
        Game(
            gameName: "Red Dead Redemption 2",
            gamePlatforms: [.ps4, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1q1f.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/l0kjrldascktx2kzqhbi.jpg",
            gameDescription: "Vivez la fin de l'ère des hors-la-loi dans l'Amérique de 1899 aux côtés d'Arthur Morgan et de la bande de Van der Linde. Entre chevauchées grandioses, braquages et rencontres mémorables, chaque détail rend ce monde saisissant.",
            gameGenres: [.adventure, .narative],
            gameReleaseYear: 2018,
            gameStudio: "Rockstar Games",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 9
        )
        ]
    
    // Insère chaque jeu créé dans le contexte SwiftData
      for game in initialGames {
          contextgame.insert(game)
      }

      // Enregistre dans Swift Data
      try? contextgame.save()
}
