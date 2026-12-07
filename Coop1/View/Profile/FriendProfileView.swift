import SwiftUI
import SwiftData

struct FriendProfileView: View {
    @Environment(\.modelContext) private var context
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    
    let friend: User
    
    var currentUser: User? {
        connectedUsers.first
    }
    
    var isAlreadyFriend: Bool {
        guard let current = currentUser else { return false }
        return current.userFriends.contains { $0.userId == friend.userId }
    }
    
    var endorseStatus: (label: String, color: Color) {
        switch friend.userEndorse {
        case ..<0:
            return ("⚠️ Attention à son comportement", .red)
        case 0:
            return ("Neutre", .gray)
        case 1...19:
            return ("Membre actif", .blue)
        default:
            return ("Mentor", .purple)
        }
    }
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 0) {
                    // Avatar
                    avatarView
                        .frame(width: 110, height: 110)
                        .padding(.top, 40)
                    
                    Text(friend.userPseudo)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.darkwhite)
                        .padding(.top, 12)
                    
                    Text("@\(friend.userMail)")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                        .padding(.top, 4)
                    
                    HStack(spacing: 40) {
                        VStack(spacing: 4) {
                            Text("\(friend.userFriends.count)")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.darkwhite)
                            Text("Amis")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                        
                        VStack(spacing: 4) {
                            Text("\(friend.userEndorse)")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.darkwhite)
                            Text("Endorsements")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                        
                        VStack(spacing: 4) {
                            Text("\(friend.userGames.count)")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.darkwhite)
                            Text("Jeux")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.top, 24)
                    
                    Text(endorseStatus.label)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(endorseStatus.color)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 6)
                        .background(endorseStatus.color.opacity(0.15))
                        .cornerRadius(15)
                        .padding(.top, 20)
                    
                    // Bio centrée (lecture seule)
                    Text(friend.userBio.isEmpty ? "Aucune bio" : friend.userBio)
                        .font(.system(size: 14))
                        .foregroundColor(.darkwhite.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 40)
                        .padding(.top, 20)
                    
                    if !friend.userTitle.isEmpty {
                        HStack(spacing: 8) {
                            ForEach(friend.userTitle, id: \.self) { title in
                                Text(title.rawValue)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(.darkwhite)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 4)
                                    .background(Color.darkpurple.opacity(0.4))
                                    .cornerRadius(12)
                            }
                        }
                        .padding(.top, 16)
                    }
                    
                    // Boutons sociaux
                    VStack(spacing: 12) {
                        if !isAlreadyFriend {
                            Button("Ajouter en ami") {
                                if let current = currentUser {
                                    current.userFriends.append(friend)
                                    try? context.save()
                                }
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.darkwhite)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.darkpurple)
                            .cornerRadius(25)
                            .padding(.top, 30)
                        } else {
                            Text("✓ Déjà ami")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.green)
                                .padding(.top, 30)
                        }
                        
                        Button("Retirer des amis") {
                            if let current = currentUser {
                                current.userFriends.removeAll { $0.userId == friend.userId }
                                try? context.save()
                            }
                        }
                        .font(.system(size: 14))
                        .foregroundColor(.red)
                        .padding(.bottom, 40)
                    }
                    .padding(.horizontal, 40)
                }
            }
        }
    }
    
    @ViewBuilder
    private var avatarView: some View {
        if let image = loadImage() {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
                .frame(width: 110, height: 110)
                .clipShape(Circle())
        } else {
            Circle()
                .fill(Color.darkpurple)
                .overlay(
                    Text(String(friend.userPseudo.prefix(1)))
                        .font(.system(size: 44, weight: .bold))
                        .foregroundColor(.darkwhite)
                )
        }
    }
    
    private func loadImage() -> UIImage? {
        let avatar = friend.userAvatar
        if avatar.isEmpty { return nil }
        
        if avatar.hasPrefix("http"), let url = URL(string: avatar) {
            if let data = try? Data(contentsOf: url) {
                return UIImage(data: data)
            }
        }
        
        if let data = Data(base64Encoded: avatar) {
            return UIImage(data: data)
        }
        
        return nil
    }
}

#Preview {
    let container = try! ModelContainer(for: User.self, Game.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    let friend = User(
        userMail: "friend@mail.com",
        userPseudo: "FriendUser",
        userPassword: "123",
        userAvatar: "",
        userIsConnected: false,
        userGames: [],
        userFriends: [],
        userTitle: [.mentor],
        userEndorse: 45,
        userBio: "Mentor passionné"
    )
    container.mainContext.insert(friend)
    return FriendProfileView(friend: friend)
        .modelContainer(container)
}
