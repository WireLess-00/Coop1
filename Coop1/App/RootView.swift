import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(\.modelContext) private var context
    @Query private var allUsers: [User]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    
    var body: some View {
        Group {
            if connectedUsers.isEmpty {
                SignInView()
            } else {
                TabuView()
            }
        }
        .task {
            if allUsers.isEmpty {
                print("BDD vide") // j'en avais besoin pour vérifier si ça marche dans la console
                
                for data in UserData.defaultUsers {
                    let user = User(
                        userMail: data.mail,
                        userPseudo: data.pseudo,
                        userPassword: data.password,
                        userAvatar: data.avatar,
                        userIsConnected: false,
                        userGames: [],
                        userFriends: [],
                        userTitle: [data.title],
                        userEndorse: data.endorse,
                        userBio: data.bio
                    )
                    context.insert(user)
                }
                
                try? context.save()
                print("Users injectés")  // j'en avais besoin pour vérifier si ça marche dans la console
            }
        }
    }
}
