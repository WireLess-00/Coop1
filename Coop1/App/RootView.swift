//
//  TabView.swift
//  Coop1
//
//  Created by Apprenant 29 on 01/12/2026.
//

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
        .task { // Remplit Swift Data
            addGames(contextgame: context) // Charge tous les jeux
            addUsers(context: context)       // Charge les users, amis et jeux
        }
    }
}

#Preview("Déconnecté") {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: User.self, Game.self, configurations: config)
    return RootView()
        .modelContainer(container)
        .preferredColorScheme(.dark)
}

#Preview("Connecté (Fake User)") {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: User.self, Game.self, configurations: config)
    
    let fakeUser = User(
        userMail: "test@mail.com",
        userPseudo: "Testeur",
        userPassword: "1234",
        userAvatar: "",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 5,
        userBio: "Fake user pour tester"
    )
    container.mainContext.insert(fakeUser)
    
    return RootView()
        .modelContainer(container)
        .preferredColorScheme(.dark)
}
