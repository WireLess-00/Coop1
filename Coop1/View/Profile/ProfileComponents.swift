//
//  ProfileComponents.swift
//  Coop1
//
//  Created by Apprenant 102 on 12/12/2026.
//

import SwiftUI
import SwiftData

extension FriendProfileView {
    var friendsStatButton: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                showFriends.toggle()
            }
        } label: {
            VStack(spacing: 4) {
                Text("\(friend.userFriends.count)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.darkwhite)
                HStack(spacing: 3) {
                    Text("Amis")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                    if !friend.userFriends.isEmpty {
                        Image(systemName: showFriends ? "chevron.up" : "chevron.down")
                            .font(.system(size: 9))
                            .foregroundColor(.gray)
                    }
                }
            }
        }
        .buttonStyle(.plain)
    }

    var friendsSection: some View {
        VStack(spacing: 12) {
            Text("Amis")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.darkwhite)

            HStack(spacing: 14) {
                ForEach(friend.userFriends) { ami in
                    avatarView(for: ami)
                        .frame(width: 50, height: 50)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.darkwhite.opacity(0.2), lineWidth: 2))
                }
            }
            .frame(maxWidth: .infinity)
        }
        .transition(.opacity.combined(with: .move(edge: .top)))
    }

    func statBlock(_ value: Int, _ label: String) -> some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.darkwhite)
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.gray)
        }
    }

    func badgeView(title: Title) -> some View {
        HStack(spacing: 4) {
            Image(systemName: badgeIcon(for: title))
                .font(.system(size: 10))
            Text(title.rawValue.capitalized)
                .font(.system(size: 12, weight: .medium))
        }
        .foregroundColor(.darkwhite)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(badgeColor(for: title).opacity(0.3))
        .clipShape(Capsule())
    }

    // couleurs et icônes associées à chaque badge
    func badgeColor(for title: Title) -> Color {
        switch title {
        case .beginner: return .gray
        case .mentor: return .purple
        case .chill: return .blue
        case .comp: return .orange
        }
    }

    func badgeIcon(for title: Title) -> String {
        switch title {
        case .beginner: return "star"
        case .mentor: return "graduationcap.fill"
        case .chill: return "leaf.fill"
        case .comp: return "flame.fill"
        }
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
            .frame(width: 110, height: 150)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(game.gameName)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.darkwhite)
                .lineLimit(2)
                .frame(width: 110, alignment: .leading)
        }
    }

    // gère trois cas : image encodée en base64, URL http/https, ou initiales par défaut
    func avatarView(for user: User) -> some View {
        Group {
            if let data = Data(base64Encoded: user.userAvatar),
               !user.userAvatar.hasPrefix("http"),
               let img = UIImage(data: data) {
                Image(uiImage: img).resizable().scaledToFill()
            } else if let url = URL(string: user.userAvatar),
                      user.userAvatar.hasPrefix("http") {
                AsyncImage(url: url) { phase in
                    if let image = phase.image {
                        image.resizable().scaledToFill()
                    } else {
                        avatarPlaceholder(for: user)
                    }
                }
            } else {
                avatarPlaceholder(for: user)
            }
        }
    }

    func avatarPlaceholder(for user: User) -> some View {
        Circle()
            .fill(Color.darkpurple)
            .overlay(
                Text(String(user.userPseudo.prefix(1)))
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.darkwhite)
            )
    }
}
