import SwiftUI
import SwiftData

struct ProfileView: View {
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    
    // Si on passe un user en paramètre, on affiche son profil (FriendProfileView)
    // Sinon on affiche le profil de l'utilisateur connecté (OwnerProfileView)
    var targetUser: User?
    
    var currentUser: User? {
        connectedUsers.first
    }
    
    var body: some View {
        Group {
            if let target = targetUser {
                // On affiche le profil d'un ami (ou de soi-même vu par un autre)
                if let current = currentUser, current.userId == target.userId {
                    OwnerProfileView(user: current)
                } else {
                    FriendProfileView(friend: target)
                }
            } else if let current = currentUser {
                // On affiche notre propre profil
                OwnerProfileView(user: current)
            } else {
                Text("Aucun utilisateur connecté")
                    .foregroundColor(.darkwhite)
            }
        }
    }
}

#Preview("Owner") {
    let container = try! ModelContainer(for: User.self, Game.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    let user = User(
        userMail: "test@mail.com",
        userPseudo: "TestUser",
        userPassword: "123",
        userAvatar: "",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill"
    )
    container.mainContext.insert(user)
    return ProfileView()
        .modelContainer(container)
}

#Preview("Friend") {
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
    return ProfileView(targetUser: friend)
        .modelContainer(container)
}
