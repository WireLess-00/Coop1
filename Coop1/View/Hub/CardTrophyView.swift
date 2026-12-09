//
//  CardTrophyView.swift
//  Coop1
//
//  Created by Apprenant 102 on 09/12/2026.
//

import SwiftUI
import SwiftData

struct CardTrophyView: View {
    let trophy: Trophy
    var showDate = true   // false = on cache la date
    @Query private var games: [Game]

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.darkwhite)
                .shadow(color: .darkpurple, radius: 2, y: 4)

            HStack(spacing: 10) {
                Image("Trophy")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 70, height: 70)
                    .shadow(color: .black.opacity(0.6), radius: 1, y: 2)

                VStack(spacing: 6) {
                    HStack {
                        AsyncImage(url: games.first { $0.gameName == trophy.gameName }?.gameLogo) { image in
                            image.resizable().scaledToFit()
                        } placeholder: {
                            Circle().fill(.gray.opacity(0.25))
                        }
                        .frame(width: 34, height: 34)

                        VStack(alignment: .leading, spacing: 0) {
                            Text("\(trophy.name)")
                                .font(.system(size: 15, weight: .bold))
                                .foregroundStyle(.bg)
                                .lineLimit(1)

                            if showDate {
                                Text("Débloqué : \(trophy.date)")
                                    .font(.caption)
                                    .foregroundStyle(.gray)
                            }
                        }
                        Spacer()
                    }

                    ProgressView(value: Double(trophy.progress), total: 100)
                        .tint(.darkpurple)
                        .shadow(color: .black.opacity(0.3), radius: 1, y: 2)

                    HStack {
                        Text(trophy.badge)
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(Capsule().fill(Color.darkpurple))
                            .shadow(color: .white, radius: 0)
                            .shadow(color: .black, radius: 1)
                        Spacer()
                        Text("\(trophy.progress)% / 100%")
                            .font(.system(size: 17, weight: .bold))
                            .foregroundStyle(.bg)
                    }
                }
            }
            .padding(12)
        }
        .fixedSize(horizontal: false, vertical: true)
    }
}

#Preview {
    let container = try! ModelContainer(for: Game.self, configurations: .init(isStoredInMemoryOnly: true))
    addGames(contextgame: container.mainContext)

    return ZStack {
        Color.bg.ignoresSafeArea()
        CardTrophyView(
            trophy: Trophy(
                gameName: "Grand Theft Auto VI",
                name: "Le Gros Coup",
                badge: "Braqueur",
                progress: 60,
                date: "25 Nov, 2026"
            )
        )
        .padding()
    }
    .modelContainer(container)
}
