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
    
    // Récupérer le user connecté
    var currentUser: User? {
        connectedUsers.first
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.bg
                    .ignoresSafeArea()
                
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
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
                        //News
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
                                .padding(.vertical, 12)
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
                                        ForEach(user.userFriends) { friend in
                                            if !friend.userConnectedGame.isEmpty {
                                                CardFriendView(
                                                    friend: friend,
                                                    game: friend.userConnectedGame[0]
                                                )
                                            }
                                        }
                                    }
                                    .padding(.horizontal)
                                    .padding(.vertical, 12)
                                }
                            }
                        }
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
