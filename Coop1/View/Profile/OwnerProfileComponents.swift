//
//  OwnerProfileComponents.swift
//  Coop1
//
//  Created by Apprenant 102 on 12/12/2026.
//

import SwiftUI
import SwiftData

extension OwnerProfileView {
    // passe tout le monde en déconnecté
    func logout() {
        allUsers.forEach { $0.userIsConnected = false }
        try? context.save()
    }

    // compteur cliquable qui déplie la liste des amis
    func friendsStatButton(user: User) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                showFriends.toggle()
            }
        } label: {
            VStack(spacing: 4) {
                Text("\(user.userFriends.count)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.darkwhite)
                HStack(spacing: 3) {
                    Text("Amis")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                    if !user.userFriends.isEmpty {
                        Image(systemName: showFriends ? "chevron.up" : "chevron.down")
                            .font(.system(size: 9))
                            .foregroundColor(.gray)
                    }
                }
            }
        }
        .buttonStyle(.plain)
    }

    func friendsSection(user: User) -> some View {
        VStack(spacing: 12) {
            Text("Amis")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.darkwhite)

            HStack(spacing: 14) {
                ForEach(user.userFriends) { friend in
                    Button {
                        selectedFriend = friend
                    } label: {
                        ProfileAvatarView(user: friend, fontSize: 20)
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.darkwhite.opacity(0.2), lineWidth: 2))
                    }
                }
            }
            .frame(maxWidth: .infinity)
        }
        .transition(.opacity.combined(with: .move(edge: .top)))
    }

    func gameCard(_ game: Game) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            AsyncImage(url: game.gameImage) { phase in
                if let image = phase.image {
                    image.resizable().scaledToFill()
                } else {
                    Color.darkpurple.opacity(0.3)
                }
            }
            .frame(height: 140)
            .frame(maxWidth: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(game.gameName)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.darkwhite)
                .lineLimit(2)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
