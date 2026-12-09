//
//  LibraryDetailView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct LibraryDetailView: View {
    let game: Game
    @State private var showAllTrophies = false
    // Affiche les trophées du jeu en question
    var gameTrophies: [Trophy] {
        trophyList.filter { $0.gameName == game.gameName }
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(game.gameName)
                    .font(.title.bold())
                    .foregroundStyle(.darkwhite)
                Text(game.gameDescription)
                    .foregroundStyle(.darkwhite)
                
                // Trophées du jeu
                if !gameTrophies.isEmpty {
                    Text("Trophées")
                        .font(.title2.bold())
                        .foregroundStyle(.darkwhite)
                        .padding(.top, 8)

                    // 3 premiers trophées
                    ForEach(showAllTrophies ? gameTrophies : Array(gameTrophies.prefix(3))) { trophy in
                        CardTrophyView(trophy: trophy, showDate: false) // Sans la date
                    }
                    // Bouton pour afficher plus
                    if gameTrophies.count > 3 {
                        HStack {
                            Spacer()
                            Button(showAllTrophies ? "Voir Moins" : "Voir Plus") {
                                showAllTrophies.toggle()
                            }
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 12)
                            .background(Color.darkpurple, in: Capsule())
                            .overlay(Capsule().stroke(.white.opacity(0.3), lineWidth: 1))
                            .shadow(color: .black.opacity(0.4), radius: 3, y: 2)
                            Spacer()
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack {
                    Text(game.gameName)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.darkwhite)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                    Spacer()
                }
                .padding(.trailing, 20)
            }
        }
    }
}

#Preview {
    NavigationStack {
        LibraryDetailView(
            game: Game(
                gameName: "Grand Theft Auto VI",
                gamePlatforms: [.pc, .ps5],
                gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocv1v.jpg",
                gameLogo: "",
                gameDescription: "Explorez l'État ensoleillé de Leonida et les rues vibrantes de Vice City.",
                gameGenres: [.adventure],
                gameReleaseYear: 2026,
                gameStudio: "Rockstar Games",
                gameMood: [.fun, .immersive],
                gameMultiOrSolo: [.solo],
                gameEstimatedTime: 75,
                gameRating: 9.9
            )
        )
        .modelContainer(for: Game.self, inMemory: true)
    }
}
