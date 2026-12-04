//
//  LibraryView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct LibraryView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var games: [Game]

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(games) { game in
                    VStack(alignment: .leading, spacing: 8) {
                        AsyncImage(url: game.gameImage) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            ZStack {
                                Color.gray.opacity(0.2)
                                ProgressView()
                            }
                        }
                        .frame(width: 150, height: 210)
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                        Text(game.gameName)
                            .font(.subheadline.weight(.semibold))
                            .lineLimit(2)
                    }
                }
            }
            .padding()
        }
        .task {
            addGames(contextgame: modelContext)
        }
    }
}


#Preview {
    LibraryView()
        .modelContainer(for: Game.self, inMemory: true)
}
