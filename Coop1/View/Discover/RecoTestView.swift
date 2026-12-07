//
//  RecoTestView.swift
//  Coop1
//
//  Created by Apprenant 101 on 07/12/2026.
//

import SwiftUI
import SwiftData

struct RecoTestView: View {
    @Environment(\.modelContext) private var context // je récupère les valeurs dans l'environnement SwiftData et je stocke ce contexte dans la variable context
    @Query private var games: [Game] // lit tous les jeux enregistrés dans la base de données et rafraîchit la vue (si ajout ou suppression)
    
    var body: some View {
        Text("Test des recommandations")
            .onAppear() { // pour que le code s'exécute au moment où la vue apparaît
                addGames(contextgame: context) // remplit la base de données si elle est vide
                scoreTest()
            }
    }
    
    func scoreTest() {
        let recommender = GameRecommender()
        
        let testForm1 = GameCriteria(selectedMoods: [.chill, .fun], selectedPlayMode: .solo, selectedPlatformGroup: .console, selectedAvailableTime: 120, selectedGenres: [.adventure])
        
        let rankings = recommender.rankedGames(games: games, criteria: testForm1)
        
        print("--- Test avec \(games.count) jeux ---")
        for game in games {
            let score = recommender.gameScore(game: game, criteria: testForm1)
            if let score = score {
                print("\(game.gameName) --> \(score)")
            } else {
                print("\(game.gameName) --> éliminé")
            }
            
        }
        
        print("--- Classement ---")
            for game in rankings {
                let score = recommender.gameScore(game: game, criteria: testForm1) // le classement de rankedGames ne renvoie que les jeux donc je dois redemander spécifiquement le score pour l'afficher dans la console
                print("\(game.gameName) | score : \(score ?? 0) | note : \(game.gameRating)") // normalement aucun jeu du classement ne peut être nil car il aura été éliminé par les filtres avant mais Swift demande que l'on gère le cas, d'où le 0)
            }
    }
}



#Preview {
    RecoTestView()
        .modelContainer(for: Game.self, inMemory: true)
}
