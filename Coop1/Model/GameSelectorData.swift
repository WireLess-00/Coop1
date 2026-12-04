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
Ensuite vérifier si le jeu correspond aux préférences : il faut qu'il ait le plus de moods et de genres en commun possibles : on lui donne un score de compatibilité ?

Etape 2 :
Une fois qu'on a éliminé les jeux pas compatibles et calculé le score, on va trier les jeux du plus compatible au moins compatible (ordre décroissant).

Etape 3 :
On prend les meilleurs résultats dispos dans la bibliothèque de l'utilisateur + les meilleurs résultats dans le catalogue de l'app que l'utilisateur ne possède pas encore (il faudra comparer les gameId de tous les jeux avec les gameId des jeux dans la bibliothèque).
*/

struct GameRecommender {
    
}
