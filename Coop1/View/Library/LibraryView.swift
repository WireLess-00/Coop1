//
//  LibraryView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct LibraryView: View {
    @Environment(\.modelContext) private var modelContext // Pour save
    @Query private var allGames: [Game] // Tous les jeux disponibles dans la base
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User] // User connecté
    @State private var selectedSection = 0 // 0 = "Mes jeux", 1 = "Tous les jeux"
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        let user = connectedUsers.first // L'utilisateur connecté
        let userGames = user?.userGames ?? [] // Les jeux liés au user
        let displayedGames = selectedSection == 0 ? userGames : allGames // Liste affichée selon l'onglet choisi

        NavigationStack {
            VStack(spacing: 12) {
                // Bibliothèque perso + le catalogue complet selection
                Picker("Affichage", selection: $selectedSection) {
                    Text("Mes jeux").tag(0)
                    Text("Tous les jeux").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(displayedGames) { game in
                            // Vérifie si le jeu est déjà dans la liste perso du user
                            let isInLibrary = userGames.contains { $0.id == game.id }

                            VStack(alignment: .leading, spacing: 8) {
                                NavigationLink {
                                    LibraryDetailView(game: game)
                                } label: {
                                    AsyncImage(url: game.gameImage) { image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    } placeholder: {
                                        ProgressView()
                                    }
                                    .frame(width: 150, height: 210)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                                .buttonStyle(.plain)

                                Text(game.gameName)
                                    .font(.subheadline.weight(.semibold))
                                    .lineLimit(2)

                                // Bouton pour ajouter ou retirer le jeu (Mes jeux)
                                if let user {
                                    Button(isInLibrary ? "Retirer" : "Ajouter") {
                                        if isInLibrary {
                                            // Retire le lien entre ce jeu et l'utilisateur
                                            user.userGames.removeAll { $0.id == game.id }
                                        } else {
                                            // Ajoute le jeu dans la liste perso de l'utilisateur
                                            user.userGames.append(game)
                                        }
                                        // Sauvegarde le changement dans SwiftData
                                        try? modelContext.save()
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .tint(isInLibrary ? .red : .blue)
                                    .controlSize(.small)
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Bibliothèque")
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: User.self, Game.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )
    addGames(contextgame: container.mainContext)
    audrey.userIsConnected = true
    container.mainContext.insert(audrey)

    return LibraryView()
        .modelContainer(container)
}
