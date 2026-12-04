//
//  ProfileView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @Query private var users: [User]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    @Environment(\.modelContext) private var context

    var currentUser: User? {
        connectedUsers.first
    }

    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            VStack {
                Button("Se déconnecter") {
                    users.forEach { $0.userIsConnected = false }
                    try? context.save()
                    print("DÉCONNEXION - Tous les users sont maintenant déconnectés")
                }
                .foregroundColor(.orange)

                if let user = currentUser {
                    Button("Supprimer le compte") {
                        context.delete(user)
                        try? context.save()
                        print("COMPTE SUPP !!!! - \(user.userPseudo)")
                    }
                    .foregroundColor(.red)
                }

                Spacer()

                Button("Afficher les users") {
                    for user in users {
                        print(user.userPseudo, user.userMail, user.userPassword)
                    }
                }
                .foregroundColor(.blue)
                .font(.title3)
                .padding(.bottom, 20)
            }
        }
    }
}

#Preview {
    let container = try! ModelContainer(for: User.self, Game.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    let user = User(
        userMail: "test@mail.com",
        userPseudo: "TestUser",
        userPassword: "123",
        userAvatar: "",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [],
        userEndorse: 0,
        userBio: ""
    )
    container.mainContext.insert(user)

    return ProfileView()
        .modelContainer(container)
}
