import SwiftUI
import SwiftData

struct FriendProfileView: View {
    @Environment(\.modelContext) private var context
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]

    let friend: User

    @State private var showFriends = false
    @State private var showReportAlert = false
    @State private var showFriendAlert = false

    private var currentUser: User? {
        connectedUsers.first
    }

    private var isAlreadyFriend: Bool {
        guard let current = currentUser else { return false }
        return current.userFriends.contains { $0.userId == friend.userId }
    }

    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {

                    HStack(spacing: 12) {
                        Button {
                            showFriendAlert = true
                        } label: {
                            Image(systemName: isAlreadyFriend ? "person.crop.circle.badge.xmark" : "person.crop.circle.badge.plus")
                                .font(.system(size: 18))
                                .foregroundColor(.darkwhite)
                                .frame(width: 40, height: 40)
                                .background(Color.darkpurple.opacity(0.4))
                                .clipShape(Circle())
                        }

                        Button {
                            showReportAlert = true
                        } label: {
                            Image(systemName: "flag")
                                .font(.system(size: 18))
                                .foregroundColor(.darkwhite)
                                .frame(width: 40, height: 40)
                                .background(Color.red.opacity(0.6))
                                .clipShape(Circle())
                        }

                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 10)

                    VStack(spacing: 16) {
                        avatarView(for: friend)
                            .frame(width: 110, height: 110)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.darkwhite.opacity(0.2), lineWidth: 2))

                        Text(friend.userPseudo)
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.darkwhite)
                    }

                    HStack(spacing: 40) {
                        friendsStatButton
                        statBlock(friend.userEndorse, "Endorsements")
                        statBlock(friend.userGames.count, "Jeux")
                    }

                    if showFriends && !friend.userFriends.isEmpty {
                        friendsSection
                    }

                    if !friend.userBio.isEmpty {
                        VStack(spacing: 8) {
                            Text("Bio")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.darkwhite)
                            Text(friend.userBio)
                                .font(.system(size: 14))
                                .foregroundColor(.darkwhite.opacity(0.85))
                                .multilineTextAlignment(.center)
                                .lineSpacing(4)
                                .frame(maxWidth: .infinity)
                                .padding(.horizontal, 40)
                        }
                    }

                    VStack(spacing: 12) {
                        HStack(spacing: 8) {
                            Spacer()
                            Text("Badges")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.darkwhite)
                            Spacer()
                        }

                        if friend.userTitle.isEmpty {
                            Text("Aucun badge")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                        } else {
                            HStack(spacing: 8) {
                                ForEach(friend.userTitle, id: \.self) { title in
                                    badgeView(title: title)
                                }
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }

                    VStack(spacing: 12) {
                        Text("Biblioth\u{E8}que")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.darkwhite)
                            .frame(maxWidth: .infinity)

                        if !friend.userGames.isEmpty {
                            if friend.userGames.count <= 3 {
                                HStack(spacing: 14) {
                                    ForEach(friend.userGames) { game in
                                        gameCard(game)
                                    }
                                }
                                .frame(maxWidth: .infinity)
                            } else {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 14) {
                                        ForEach(friend.userGames) { game in
                                            gameCard(game)
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                        }
                    }

                    Spacer().frame(height: 40)
                }
                .padding(.top, 20)
            }
        }
        // Popup ajout/suppression d'ami
        .alert(isAlreadyFriend ? "Retirer cet ami ?" : "Ajouter cet ami ?", isPresented: $showFriendAlert) {
            Button("Annuler", role: .cancel) {}
            Button(isAlreadyFriend ? "Retirer" : "Ajouter", role: .destructive) {
                toggleFriend()
            }
        } message: {
            Text(isAlreadyFriend
                ? "\(friend.userPseudo) sera retiré de ta liste d'amis."
                : "\(friend.userPseudo) sera ajouté à ta liste d'amis.")
        }
        // Popup signalement
        .alert("Signaler ce profil ?", isPresented: $showReportAlert) {
            Button("Annuler", role: .cancel) {}
            Button("Signaler", role: .destructive) {
                reportUser()
            }
        } message: {
            Text("Ton signalement est anonyme. L'endorsement de \(friend.userPseudo) sera réduit.")
        }
    }

    private var friendsStatButton: some View {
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

    private var friendsSection: some View {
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

    private func toggleFriend() {
        guard let current = currentUser else { return }
        if let idx = current.userFriends.firstIndex(where: { $0.userId == friend.userId }) {
            current.userFriends.remove(at: idx)
            print("AMI RETIRÉ : \(friend.userPseudo)")
        } else {
            current.userFriends.append(friend)
            print("AMI AJOUTÉ : \(friend.userPseudo)")
        }
        try? context.save()
    }

    private func reportUser() {
        friend.userEndorse -= 1
        try? context.save()
        print("SIGNALÉ : \(friend.userPseudo) - Endorsement : \(friend.userEndorse)")
    }

    private func statBlock(_ value: Int, _ label: String) -> some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.darkwhite)
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.gray)
        }
    }

    private func badgeView(title: Title) -> some View {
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

    private func badgeColor(for title: Title) -> Color {
        switch title {
        case .beginner: return .gray
        case .mentor: return .purple
        case .chill: return .blue
        case .comp: return .orange
        }
    }

    private func badgeIcon(for title: Title) -> String {
        switch title {
        case .beginner: return "star"
        case .mentor: return "graduationcap.fill"
        case .chill: return "leaf.fill"
        case .comp: return "flame.fill"
        }
    }

    private func gameCard(_ game: Game) -> some View {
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

    private func avatarView(for user: User) -> some View {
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

    private func avatarPlaceholder(for user: User) -> some View {
        Circle()
            .fill(Color.darkpurple)
            .overlay(
                Text(String(user.userPseudo.prefix(1)))
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.darkwhite)
            )
    }
}
