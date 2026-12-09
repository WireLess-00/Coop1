//
//  GameSelectorData.swift
//  Coop1
//
//  Created by Apprenant 101 on 02/12/2026.
//

import Foundation

// On ne veut pas stocker les réponses du formulaire ni la recommandation de manière durable donc pas besoin de faire des class, ni d'utiliser SwiftData ici

// Une struct pour stocker les réponses de l'utilisateur au formulaire, ses critères pour le choix du jeu :

 struct GameCriteria {
     var selectedMoods : Set<Mood> = [] // // un set pour éviter les doublons et problèmes d'ordre, le set est vide au départ et l'utilisateur peut en choisir un ou plusieurs : par exemple Chill et Immersion, ou Défi & Fun (RocketLeague?)
     var selectedPlayMode : PlayMode? // ? car tant que pas remplie la variable est égale à nil
     var selectedPlatformGroup : PlatformGroup?
     var selectedAvailableTime : Int = 0 // en minutes, 0 car pas encore renseigné, dans la view je vais le limiter à "4h et +"
     var selectedGenres : Set<Genre> = []
     
     var formIsComplete : Bool { // propriété calculée qui permettra de désactiver le bouton "trouver mon jeu" si les questions obligatoires ne sont pas remplies
         if !selectedMoods.isEmpty && selectedPlayMode != nil && selectedPlatformGroup != nil && selectedAvailableTime != 0 {
             return true
         }
         else {
             return false
         }
     }
     
     var missingFields : [String] { // permet d'afficher un message d'erreur à l'utilisateur en fonction du critère obligatoire qu'il a oublié de remplir
         var missing : [String] = []
         if selectedMoods.isEmpty {
             missing.append("mood")
         }
         if selectedPlayMode == nil {
             missing.append("solo ou multi")
         }
         if selectedPlatformGroup == nil {
             missing.append("plateforme")
         }
         if selectedAvailableTime == 0 {
             missing.append("temps disponible")
         }
         return missing
     }
}

// Une struct pour les résultats de la recommandation de jeu :

struct GameRecommendationResult {
    var fromLibrary: [Game] // les meilleurs jeux que l'utilisateur possède dans sa bibliothèque
    var toDiscover: [Game] // les meilleurs jeux qu'il ne possède pas encore, dans notre catalogue
}

 
// Une struct pour la recommandation de jeu :

struct GameRecommender {
    
    // La fonction pour calculer le score de compatibilité (plus il est haut, mieux c'est), elle doit renvoyer un Int ou bien nil si le jeu est éliminé
    func gameScore (game : Game, criteria : GameCriteria) -> Int? {
        
        // selectedPlayMode et selectedPlatformGroup sont des optionnels, donc il faut les déballer pour que le compilateur puisse utiliser leurs valeurs. Avec guard let on vérifie que les deux réponses existent, sinon on renvoie nil tout de suite
        guard let mode = criteria.selectedPlayMode,
              let group = criteria.selectedPlatformGroup
                else { return nil}
        
        // filtres éliminatoires
        if !game.gameMultiOrSolo.contains(mode) { return nil} // si le jeu ne contient pas le mode de jeu sélectionné, élimine-le
        if !game.gamePlatforms.contains(where: { $0.group == group }) { return nil } // si le jeu ne contient aucune Platform qui correspond au PlatformGroup sélectionné, élimine-le. $0 désigne l'élément en cours d'examen donc chaque plateforme du tableau, tour à tour, et on le compare avec le selectedPlatformGroup (group dans la fonction gameScore)
        if criteria.selectedAvailableTime < 240 && game.gameEstimatedTime > criteria.selectedAvailableTime { return nil } // si le temps dispo de l'utilisateur est bien inférieur à 4h (la limite max que j'ai fixée pour le temps dispo, 4h = 240min) et que le jeu a un temps de session moyen supérieur au temps dispo alors élimine-le. Cela veut dire que si l'utilisateur indique avoir 4h ou + de temps dispo, aucun jeu ne sera éliminé sur la base du critère de temps.
        
        // filtres de préférences
        var score = 0
        
        score += Set(game.gameMood).intersection(criteria.selectedMoods).count * 4 // je transforme les paramètres du jeu en Set pour utiliser intersection qui va retourner uniquement les éléments en commun. Le mood étant obligatoire, il "pèse" 2x plus lourd dans le score que les genres (d'où le *4 et *2)
        
        score += Set(game.gameGenres).intersection(criteria.selectedGenres).count * 2
        
        // éliminer les jeux avec un score de 0 (penser à prévoir un message dans la vue si aucun jeu ne correspond à la combinaison de critères de l'utilisateur)
        if score == 0 {
            return nil
        }
        else {
            return score
        }
    }
    
    // La fonction pour trier les jeux en fonction de leur score : du plus compatible au moins compatible
   func rankedGames(games: [Game], criteria: GameCriteria) -> [Game] {
       
       // Associer chaque jeu à son score
       let scoredGames = games.compactMap { game -> (game: Game, score: Int)? in // compactMap transforme chaque jeu en une paire jeu et score (qui sera un Int ou nil), et élimine ceux qui sont nil
           guard let score = gameScore(game: game, criteria: criteria) else { // on calcule le score de chaque jeu
               return nil } // si le score est nil, il sera éliminé par compactMap
           return (game, score) // on renvoie la paire jeu et score
       }
       
       // Trier les paires jeu & score
       let sortedGames = scoredGames.sorted { gameA, gameB in // pour savoir si gameA doit passer devant gameB, le sorted va reposer cette question autant de fois que nécéssaire jusqu'à ce que l'ordre soit juste
           if gameA.score != gameB.score {
               return gameA.score > gameB.score
           }
           return gameA.game.gameRating > gameB.game.gameRating // si les deux jeux ont le même score (égalité), mets celui avec le meilleur rating en premier. Si les jeux ont une égalité parfaite même avec le ranking, l'ordre sera aléatoire pour l'instant
       }
       return sortedGames.map { $0.game } // map permet de ne garder que le jeu (dans la paire jeu & score)
    }
    
   /* Etape 3 :
    On prend les meilleurs résultats dispos dans la bibliothèque de l'utilisateur + les meilleurs résultats dans le catalogue de l'app que l'utilisateur ne possède pas encore (il faudra comparer les gameId de tous les jeux avec les gameId des jeux dans la bibliothèque).
    */
    
    func recommendGames(library: [Game], catalog: [Game], criteria: GameCriteria) -> GameRecommendationResult {
        
        // Garder les 2 meilleurs jeux de la bibliothèque
        let bestOwnedGames = Array(rankedGames(games: library, criteria: criteria).prefix(2)) // Array convertit une suite d'éléments en tableau (ici la suite de jeux que va me donner la fonction rankedGames), prefix permet de garder seulement les 2 premiers jeux du classement
        
        // Définir quels jeux du catalogue l'utilisateur ne possède pas
        let ownedGamesIDs = Set(library.map { $0.gameId }) // map permet de ne garder que les Id des jeux de la librairie
        let notOwnedGames = catalog.filter { !ownedGamesIDs.contains($0.gameId) } // filter garde uniquement les éléments pour lesquels la condition est vraie, ici garde le jeu si son identifiant n'est pas dans ownedGamesIDs
        
        //Garder les 2 meilleurs jeux à découvrir pour l'utilisateur
        let bestNewGames = Array(rankedGames(games: notOwnedGames, criteria: criteria).prefix(2))
        
        return GameRecommendationResult(fromLibrary: bestOwnedGames, toDiscover: bestNewGames)
    }
}
