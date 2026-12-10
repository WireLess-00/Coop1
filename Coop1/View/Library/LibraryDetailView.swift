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

    // Trophées liés au jeu
    var gameTrophies: [Trophy] {
        trophyList.filter { $0.gameName == game.gameName }
    }

    // 3 trophées par défaut, ou tous si déplié
    var visibleTrophies: [Trophy] {
        showAllTrophies ? gameTrophies : Array(gameTrophies.prefix(3))
    }

    var body: some View {
        let sections = [
            ("Genres", game.gameGenres.map(\.rawValue)),
            ("Ambiance", game.gameMood.map(\.rawValue)),
            ("Mode de jeu", game.gameMultiOrSolo.map(\.rawValue)),
            ("Plateformes", game.gamePlatforms.map(\.rawValue))
        ]

        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                ZStack(alignment: .topTrailing) {
                    Color.black.opacity(0.3)

                    AsyncImage(url: game.gameImage) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .scaledToFit()
                        } else if phase.error != nil {
                            Image(systemName: "photo")
                                .font(.title)
                                .foregroundStyle(.darkwhite.opacity(0.6))
                        } else {
                            ProgressView()
                                .tint(.darkpurple)
                        }
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                    RatingBadgeView(rating: game.gameRating)
                        .padding(10)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 185)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.12), lineWidth: 1))

                Text("Sorti en \(game.gameReleaseYear, format: .number.grouping(.never)) • Par \(game.gameStudio)")
                    .font(.subheadline)
                    .foregroundStyle(.darkwhite.opacity(0.75))

                HStack(spacing: 6) {
                    Image(systemName: "clock")
                    Text("Session moyenne : \(formattedTime(minutes: game.gameEstimatedTime))")
                }
                .font(.headline.weight(.medium))
                .foregroundStyle(.darkpurple)

                Text(game.gameDescription)
                    .font(.body)
                    .foregroundStyle(.darkwhite.opacity(0.9))

                ForEach(sections, id: \.0) { title, values in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(title)
                            .font(.headline.bold())
                            .foregroundStyle(.darkwhite)

                        // Lignes de 3 badges maximum
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(Array(stride(from: 0, to: values.count, by: 3)), id: \.self) { start in
                                HStack(spacing: 8) {
                                    ForEach(values[start..<min(start + 3, values.count)], id: \.self) { item in
                                        Text(item)
                                            .font(.subheadline.bold())
                                            .foregroundStyle(.white)
                                            .lineLimit(1)
                                            .minimumScaleFactor(0.8)
                                            .padding(.horizontal, 14)
                                            .padding(.vertical, 7)
                                            .background(.darkpurple, in: Capsule())
                                    }
                                }
                            }
                        }
                    }
                }

                if !gameTrophies.isEmpty {
                    Text("Trophées")
                        .font(.headline.bold())
                        .foregroundStyle(.darkwhite)

                    ForEach(visibleTrophies) { trophy in
                        CardTrophyView(trophy: trophy, showDate: false)
                    }

                    if gameTrophies.count > 3 {
                        HStack {
                            Spacer()
                            Button(showAllTrophies ? "Voir Moins" : "Voir Plus") {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    showAllTrophies.toggle()
                                }
                            }
                            .font(.system(size: 15, weight: .medium))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 40)
                            .padding(.vertical, 12)
                            .background(Color.darkpurple, in: Capsule())
                            .overlay(Capsule().stroke(.white.opacity(0.3), lineWidth: 1))
                            Spacer()
                        }
                    }
                }
            }
            .padding()
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack(spacing: 8) {
                    AsyncImage(url: game.gameLogo) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        EmptyView()
                    }
                    .frame(width: 28, height: 28)

                    Text(game.gameName)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.darkwhite)
                        .fixedSize(horizontal: true, vertical: false)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        LibraryDetailView(
            game: Game(
                gameName: "Grand Theft Auto VI",
                gamePlatforms: [.ps5, .xboxseries],
                gameImage: "https://images.igdb.com/igdb/image/upload/t_1080p/cocv1v.jpg",
                gameLogo: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png",
                gameDescription: "Explorez l'État ensoleillé de Leonida et les rues vibrantes de Vice City dans un monde ouvert plus vivant que jamais.",
                gameGenres: [.adventure],
                gameReleaseYear: 2026,
                gameStudio: "Rockstar Games",
                gameMood: [.immersive, .fun],
                gameMultiOrSolo: [.solo],
                gameEstimatedTime: 75,
                gameRating: 9.9
            )
        )
        .modelContainer(for: Game.self, inMemory: true)
    }
}
