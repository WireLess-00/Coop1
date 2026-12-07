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
        .task { //Remplit Swift Data
            addGames(contextgame: context) // Charge tout les jeux
            
            if allUsers.isEmpty {
                context.insert(audrey)
                context.insert(lulu)
                context.insert(marjorie)
                context.insert(ben)
                
                do {
                    try context.save()
                    print("Utilisateurs de démonstration enregistrés !")
                } catch {
                    print("Erreur lors de l'enregistrement : \(error.localizedDescription)")
                }
            }
        }
//        .task {
//            if allUsers.isEmpty {
//                print("BDD vide") // j'en avais besoin pour vérifier si ça marche dans la console
//
//                for data in UserData.defaultUsers {
//                    let user = User(
//                        userMail: data.mail,
//                        userPseudo: data.pseudo,
//                        userPassword: data.password,
//                        userAvatar: data.avatar,
//                        userIsConnected: false,
//                        userGames: [],
//                        userFriends: [],
//                        userTitle: [data.title],
//                        userEndorse: data.endorse,
//                        userBio: data.bio
//                    )
//                    context.insert(user)
//                }
//
//                try? context.save()
//                print("Users injectés")  // j'en avais besoin pour vérifier si ça marche dans la console
//            }
//        }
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
