//
//  DiscoverResultView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct DiscoverResultView: View {
    
    let criteria: GameCriteria
    
    // récupère les jeux de la base de données SwiftData (le catalogue)
    @Query private var games: [Game]
    
    // récupère le user connecté pour pouvoir regarder dans sa bibliothèque
    @Query(filter: #Predicate<User> { $0.userIsConnected }) // on garde les users avec userIsConnected == true
    private var connectedUsers: [User] // je stocke le user connecté ici
    private var currentUser: User? { connectedUsers.first } // je récupère le premier utilisateur du tableau des connectés
    
    // Le calcul et résultat de la recommandation
    private var result: GameRecommendationResult {
        GameRecommender().recommendGames(library: currentUser?.userGames ?? [], catalog: games, criteria: criteria)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.bg
                    .ignoresSafeArea()
                ScrollView {
                    VStack (alignment: .leading) {
                        
                        // Résultats dans la bibliothèque
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(.darkwhite))
                                .shadow(color: .darkpurple, radius: 2, y: 4)
                            VStack (alignment: .leading) {
                                Text("Dans ta bibliothèque")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundStyle(.black)
                                    .padding(.bottom, 12)
                                
                                if currentUser?.userGames.isEmpty ?? true { // ?? permet d'extraire la valeur d'un optionnel et de renvoyer une autre valeur s'il est nil, ici s'il est nil je renvoie true
                                    Text("Ta bibliothèque est vide. Commence par ajouter des jeux !")
                                        .foregroundStyle(.black)
                                        .padding(.bottom, 12)
                                } else if result.fromLibrary.isEmpty {
                                    Text("Aucun jeu de ta bibliothèque ne correspond.")
                                        .foregroundStyle(.black)
                                        .padding(.bottom, 12)
                                } else {
                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack(spacing: 16) {
                                            ForEach(result.fromLibrary) { game in
                                                GameCardResultView(game: game)
                                            }
                                        }
                                    }
                                }
                            }
                            .padding(12)
                        }
                        
                        
                        // Résultats du catalogue
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(.darkwhite))
                                .shadow(color: .darkpurple, radius: 2, y: 4)
                            VStack (alignment: .leading) {
                                Text("À découvrir")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundStyle(.black)
                                    .padding(.bottom, 12)
                                
                                if result.toDiscover.isEmpty {
                                    Text("Aucun jeu du catalogue ne correspond.")
                                        .foregroundStyle(.black)
                                        .padding(.bottom, 12)
                                } else {
                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack(spacing: 16) {
                                            ForEach(result.toDiscover) { game in
                                                GameCardResultView(game: game)
                                            }
                                        }
                                    }
                                }
                            }
                            .padding(12)
                        }
                        .padding(.top, 20)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        HStack {
                            Text("Tes résultats")
                                .font(.system(size: 35, weight: .bold))
                                .foregroundStyle(.darkwhite)
                                .fixedSize(horizontal: true, vertical: false)
                            
                        }
                        .padding(.trailing, 150)
                    }
                }
                
            }
        }
        //
        
    }
}

#Preview {
    DiscoverResultView(criteria: GameCriteria())
        .modelContainer(for: [Game.self, User.self], inMemory: true)
}
