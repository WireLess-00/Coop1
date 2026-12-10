//
//  HubBView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct HubView: View {
    @Binding var selectedTab: Int
    @Query private var games: [Game] // Jeux chargés dans SwiftData
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User] // Users connecté

    // Bouton "Voir plus" trophées
    @State private var showAllTrophies = false

    // Récupérer le user connecté
    var currentUser: User? {
        connectedUsers.first
    }

    // Trophées à afficher
    var hubTrophies: [Trophy] {
        trophyList.filter { $0.showInHub }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bg
                    .ignoresSafeArea()

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Hub")
                                .font(.system(size: 35, weight: .bold))
                                .foregroundStyle(.darkwhite)
                                .padding(.leading)
                            Spacer()
                            // Bouton profil si le user est connecté
                            if let user = currentUser {
                                ButtonProfileView(user: user, selectedTab: $selectedTab)
                            }
                            // Cloche qui mène aux notifications avec une gommettes si y'en a
                            ZStack(alignment: .topTrailing) {
                                NavigationLink(destination: NotificationDetailView()) {
                                    Image(systemName: "bell")
                                        .font(.system(size: 28, weight: .regular))
                                        .foregroundColor(.darkwhite)
                                    if !notifications.isEmpty {
                                        Circle()
                                            .fill(.darkpurple)
                                            .stroke(.bg, lineWidth: 1.5)
                                            .frame(width: 8, height: 8)
                                            .offset(x: -20, y: -6)
                                    }
                                }
                            }
                        }

                        // News
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Nouveautés")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(.darkwhite)
                                .padding(.horizontal)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 14) {
                                    ForEach(newsList) { item in
                                        NavigationLink {
                                            // Game correspondant dans SwiftData pour le passer au NewDetailView
                                            DetailNewView(
                                                news: item,
                                                game: games.first { $0.gameName == item.newGameName }
                                            )
                                        } label: {
                                            CardNewView(news: item)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                                .padding(.horizontal)
                                .padding(.vertical, 6)
                            }
                        }

                        // Amis en jeu
                        if let user = currentUser {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Amis en jeu")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.darkwhite)
                                    .padding(.horizontal)
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 16) {
                                        if user.userFriends.isEmpty {
                                            Text("Ajoute des amis pour les voir en jeu !")
                                                .foregroundStyle(.darkwhite.opacity(0.7))
                                                .padding(.vertical, 8)
                                        } else {
                                            ForEach(user.userFriends) { friend in
                                                if !friend.userConnectedGame.isEmpty {
                                                    CardFriendView(
                                                        friend: friend,
                                                        game: friend.userConnectedGame[0]
                                                    )
                                                }
                                            }
                                        }
                                    }
                                    .padding(.horizontal)
                                    .padding(.vertical, 6)
                                }
                            }
                        }

                        // Trophées récents
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Trophées Récents")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundStyle(.darkwhite)

                            // 3 premiers trophées
                            ForEach(showAllTrophies ? hubTrophies : Array(hubTrophies.prefix(2))) { trophy in
                                if let game = games.first(where: { $0.gameName == trophy.gameName }) {
                                    NavigationLink {
                                        LibraryDetailView(game: game)
                                    } label: {
                                        CardTrophyView(trophy: trophy)
                                    }
                                    .buttonStyle(.plain)
                                } else {
                                    CardTrophyView(trophy: trophy)
                                }
                            }

                            // Bouton pour afficher plus
                            if hubTrophies.count > 2 {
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
                                    .padding(.vertical, 8)
                                    .background(Color.darkpurple, in: Capsule())
                                    .overlay(Capsule().stroke(.white.opacity(0.3), lineWidth: 1))
                                    .shadow(color: .black.opacity(0.4), radius: 3, y: 2)
                                    Spacer()
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom)

                        Spacer()
                    }
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var selectedTab = 0
    let container = try! ModelContainer(for: User.self, Game.self, configurations: .init(isStoredInMemoryOnly: true))

    addGames(contextgame: container.mainContext)
    container.mainContext.insert(audrey)
    container.mainContext.insert(lulu)
    container.mainContext.insert(marjorie)
    container.mainContext.insert(ben)

    let allGames = (try? container.mainContext.fetch(FetchDescriptor<Game>())) ?? []

    marjorie.userIsConnected = true

    if allGames.count >= 3 {
        audrey.userConnectedGame = [allGames[0]]
        lulu.userConnectedGame = [allGames[0]]
        marjorie.userConnectedGame = [allGames[1]]
        ben.userConnectedGame = [allGames[2]]
    }
    audrey.userFriends = [lulu, marjorie, ben]
    lulu.userFriends = [audrey, marjorie, ben]
    marjorie.userFriends = [audrey, lulu, ben]
    ben.userFriends = [audrey, lulu, marjorie]

    return HubView(selectedTab: $selectedTab)
        .modelContainer(container)
}
