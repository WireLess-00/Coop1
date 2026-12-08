//
//  CardFriendView.swift
//  Coop1
//
//  Created by Apprenant 102 on 08/12/2026.
//

import SwiftUI
import SwiftData

struct CardFriendView: View {
    let friend: User
    let game: Game
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                NavigationLink {
                    FriendProfileView(friend: friend)
                } label: {
                    ZStack(alignment: .bottomTrailing) {
                        AsyncImage(url: URL(string: friend.userAvatar)) { image in
                            image
                                .resizable()
                                .scaledToFill()
                        } placeholder: {
                            Image(systemName: "person.circle.fill")
                                .resizable()
                                .foregroundStyle(.gray)
                        }
                        .frame(width: 44, height: 44)
                        .clipShape(Circle())
                        Circle()
                            .stroke(.darkwhite, lineWidth: 2)
                            .frame(width: 44, height: 44)
                        Circle()
                            .fill(.green)
                            .stroke(.bg, lineWidth: 2)
                            .frame(width: 12, height: 12)
                    }
                }
                Text("Actif")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 5)
                    .background(Color.darkpurple)
                    .cornerRadius(20)
                    .shadow(color: .white, radius: 0)
                    .shadow(color: .black, radius: 1.5)
            }
            NavigationLink {
                LibraryDetailView(game: game)
            } label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.darkwhite)
                        .shadow(color: .darkpurple, radius: 1, y: 5)
                    
                    HStack(spacing: 10) {
                        AsyncImage(url: game.gameLogo) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40, height: 40)
                        } placeholder: {
                            Image(systemName: "gamecontroller.fill")
                                .foregroundStyle(.black)
                        }
                        .frame(width: 34, height: 34)
                        Text(game.gameName)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundStyle(.black)
                            .lineLimit(1)
                            .frame(maxWidth: 150, alignment: .leading)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                }
                .fixedSize()
            }
        }
    }
}

#Preview {
    let previewGame = Game(
        gameName: "Overwatch 2",
        gamePlatforms: [.pc],
        gameImage: "",
        gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/73aaacf9803fed2a04f802f3f85225e5.png",
        gameDescription: "Jeu en équipe",
        gameGenres: [.fps],
        gameReleaseYear: 2022,
        gameStudio: "Blizzard",
        gameMood: [.fun],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 30,
        gameRating: 4.5
    )
    
    NavigationStack {
        ZStack {
            Color.bg.ignoresSafeArea()
            CardFriendView(friend: lulu, game: previewGame)
        }
    }
    .modelContainer(for: [User.self, Game.self], inMemory: true)
}
