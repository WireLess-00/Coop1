//
//  GameSelectorData.swift
//  Coop1
//
//  Created by Apprenant 101 on 02/12/2026.
//

import Foundation

// On ne veut pas stocker les réponses du formulaire ni la recommandation de manière durable donc pas besoin de faire des class, ni d'utiliser SwiftData ici

// Une première struct pour stocker les réponses de l'utilisateur au formulaire, ses critères pour le choix du jeu :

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
}

 
/* Une deuxième struct pour la recommandation de jeu :

Etape 1 :
D'abord vérifier si les jeux sont compatibles avec les critères éliminatoires : le mode de jeu (multi ou solo), la plateforme, si le temps de jeu moyen est supérieur au temps renseigné par l'utilisateur (sauf si c'est 4h et +).
Ensuite vérifier si le jeu correspond aux préférences : il faut qu'il ait le plus de moods et de genres en commun possibles : on va lui attribuer un score de compatibilité.

Etape 2 :
Une fois qu'on a éliminé les jeux pas compatibles et calculé le score, on va trier les jeux du plus compatible au moins compatible (ordre décroissant).

Etape 3 :
On prend les meilleurs résultats dispos dans la bibliothèque de l'utilisateur + les meilleurs résultats dans le catalogue de l'app que l'utilisateur ne possède pas encore (il faudra comparer les gameId de tous les jeux avec les gameId des jeux dans la bibliothèque).
*/


struct GameRecommender {
    
    // La fonction pour calculer le score (plus il est haut, mieux c'est), elle doit renvoyer un Int ou bien nil si le jeu est éliminé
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
    
   /* func rankedGames(games: [Game], criteria: GameCriteria) -> [Game] {
        
    } */
}

// Déplacer le test de calcul de score dans une vue
let recommender = GameRecommender()

let testForm1 = GameCriteria(selectedMoods: [.chill, .fun], selectedPlayMode: .solo, selectedPlatformGroup: .console, selectedAvailableTime: 120, selectedGenres: [.adventure])

// let score

