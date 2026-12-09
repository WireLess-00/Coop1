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
    @Query private var allGames: [Game]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    @State private var selectedSection = 0 // 0 = "Mes jeux", 1 = "Tous les jeux"
    @State private var searchText = ""
    @State private var filterVM = LibraryFilterViewModel()

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        let user = connectedUsers.first
        let userGames = user?.userGames ?? []
        let baseGames = selectedSection == 0 ? userGames : allGames
        let searchedGames = baseGames.filter { game in
            searchText.isEmpty || game.gameName.localizedCaseInsensitiveContains(searchText)
        }
        let displayedGames = filterVM.filteredGames(searchedGames)

        NavigationStack {
            ZStack {
                Color.bg
                    .ignoresSafeArea()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Bibliothèque")
                                .font(.system(size: 35, weight: .bold))
                                .foregroundStyle(.darkwhite)

                            Spacer()

                            Menu {
                                ForEach(LibrarySortOption.allCases, id: \.self) { option in
                                    Button {
                                        filterVM.sortOption = option
                                    } label: {
                                        if filterVM.sortOption == option {
                                            Label(option.rawValue, systemImage: "checkmark")
                                        } else {
                                            Text(option.rawValue)
                                        }
                                    }
                                }
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: "arrow.up.arrow.down")
                                        .font(.caption.bold())
                                    Text(filterVM.sortOption.rawValue)
                                        .font(.caption.bold())
                                }
                                .foregroundStyle(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(Capsule().fill(Color.darkpurple))
                                .overlay(Capsule().stroke(.white.opacity(0.25), lineWidth: 1))
                            }
                        }
                        .padding(.horizontal)

                        HStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .font(.subheadline)
                                .foregroundStyle(.darkwhite.opacity(0.75))

                            ZStack(alignment: .leading) {
                                if searchText.isEmpty {
                                    Text("Recherche de jeux...")
                                        .font(.subheadline)
                                        .foregroundStyle(.darkwhite.opacity(0.7))
                                }

                                TextField("", text: $searchText)
                                    .font(.subheadline)
                                    .foregroundStyle(.darkwhite)
                                    .tint(.darkpurple)
                            }

                            if !searchText.isEmpty {
                                Button {
                                    searchText = ""
                                } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .font(.subheadline)
                                        .foregroundStyle(.darkwhite.opacity(0.7))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color.gray.opacity(0.25))
                        .foregroundStyle(.darkwhite)
                        .clipShape(Capsule())
                        .padding(.horizontal)

                        Picker("Affichage", selection: $selectedSection) {
                            Text("Mes jeux").tag(0)
                            Text("Tous les jeux").tag(1)
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal)

                        if displayedGames.isEmpty {
                            Text("Aucun jeu trouvé.")
                                .foregroundStyle(.darkwhite.opacity(0.75))
                                .frame(maxWidth: .infinity)
                                .padding(.top, 32)
                        } else {
                            LazyVGrid(columns: columns, spacing: 16) {
                                ForEach(displayedGames) { game in
                                    let isInLibrary = userGames.contains { $0.id == game.id }

                                    VStack(alignment: .leading, spacing: 8) {
                                        NavigationLink {
                                            LibraryDetailView(game: game)
                                        } label: {
                                            ZStack(alignment: .topTrailing) {
                                                Color.black.opacity(0.3)

                                                AsyncImage(url: game.gameImage) { phase in
                                                    if let image = phase.image {
                                                        image
                                                            .resizable()
                                                            .interpolation(.high)
                                                            .scaledToFit()
                                                            .clipShape(RoundedRectangle(cornerRadius: 12))
                                                            .padding(8)
                                                    } else if phase.error != nil {
                                                        Image(systemName: "photo")
                                                            .font(.title2)
                                                            .foregroundStyle(.darkwhite.opacity(0.6))
                                                    } else {
                                                        ProgressView()
                                                            .tint(.darkpurple)
                                                    }
                                                }
                                                .frame(maxWidth: 155, maxHeight: .infinity)
                                                .frame(maxWidth: .infinity, maxHeight: .infinity)

                                                RatingBadgeView(rating: game.gameRating)
                                                    .padding(8)
                                            }
                                            .frame(maxWidth: .infinity)
                                            .frame(height: 225)
                                            .clipShape(RoundedRectangle(cornerRadius: 16))
                                            .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.12), lineWidth: 1))
                                        }
                                        .buttonStyle(.plain)

                                        Text(game.gameName)
                                            .font(.subheadline.bold())
                                            .foregroundStyle(.darkwhite)
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity, alignment: .leading)

                                        if let user {
                                            Button {
                                                if isInLibrary {
                                                    user.userGames.removeAll { $0.id == game.id }
                                                } else {
                                                    user.userGames.append(game)
                                                }
                                                try? modelContext.save()
                                            } label: {
                                                Text(isInLibrary ? "Retirer" : "Ajouter")
                                                    .font(.caption.bold())
                                                    .foregroundStyle(.white)
                                                    .frame(maxWidth: .infinity)
                                                    .padding(.vertical, 7)
                                                    .background(
                                                        Capsule()
                                                            .fill(isInLibrary ? Color.red.opacity(0.75) : Color.darkpurple)
                                                    )
                                                    .overlay(Capsule().stroke(.white.opacity(0.25), lineWidth: 1))
                                            }
                                            .buttonStyle(.plain)
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                        }
                    }
                }
            }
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
