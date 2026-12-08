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

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(game.gameName)
                    .font(.title.bold())
                Text(game.gameDescription)
            }
            .padding()
        }
        .navigationTitle(game.gameName)
    }
}

#Preview {
    NavigationStack {
        LibraryDetailView(
            game: Game(
                gameName: "Minecraft",
                gamePlatforms: [.pc, .ps5],
                gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8fu7.jpg",
                gameLogo: "",
                gameDescription: "Jeu bac à sable de construction et de survie.",
                gameGenres: [.adventure],
                gameReleaseYear: 2011,
                gameStudio: "Mojang Studios",
                gameMood: [.fun, .chill],
                gameMultiOrSolo: [.solo, .multi],
                gameEstimatedTime: 90,
                gameRating: 9
            )
        )
        .modelContainer(for: Game.self, inMemory: true)
    }
}
