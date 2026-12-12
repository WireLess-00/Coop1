//
//  ProfileSharedComponents.swift
//  Coop1
//
//  Created by Apprenant 102 on 12/12/2026.
//

import SwiftUI

struct ProfileStatBlock: View {
    let value: Int
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.darkwhite)
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.gray)
        }
    }
}

struct ProfileBadgeView: View {
    let title: Title

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 10))
            Text(title.rawValue.capitalized)
                .font(.system(size: 12, weight: .medium))
        }
        .foregroundColor(.darkwhite)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(color.opacity(0.3))
        .clipShape(Capsule())
    }

    private var color: Color {
        switch title {
        case .beginner: return .gray
        case .mentor: return .purple
        case .chill: return .blue
        case .comp: return .orange
        }
    }

    private var icon: String {
        switch title {
        case .beginner: return "star"
        case .mentor: return "graduationcap.fill"
        case .chill: return "leaf.fill"
        case .comp: return "flame.fill"
        }
    }
}

// gère base64, URL web ou initiale par défaut
struct ProfileAvatarView: View {
    let user: User
    var fontSize: CGFloat = 20

    var body: some View {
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
                    placeholder
                }
            }
        } else {
            placeholder
        }
    }

    private var placeholder: some View {
        Circle()
            .fill(Color.darkpurple)
            .overlay(
                Text(String(user.userPseudo.prefix(1)))
                    .font(.system(size: fontSize, weight: .bold))
                    .foregroundColor(.darkwhite)
            )
    }
}
