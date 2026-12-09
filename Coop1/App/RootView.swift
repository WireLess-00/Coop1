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
                
                context.insert(yves)
                context.insert(maiwenn)
                context.insert(claudine)
                context.insert(aleesha)
                context.insert(aya)
                context.insert(litan)
                context.insert(jose)
                context.insert(alex)
                        
                // Ajouter des amis
                marjorie.userFriends = [audrey, lulu]
                audrey.userFriends = [marjorie]
                lulu.userFriends = [marjorie]
                ben.userFriends = []
                
                // Récupère tous les jeux dans SwiftData
                let allGames = (try? context.fetch(FetchDescriptor<Game>())) ?? []
                //Vérifie qu'il à bien récup
                if allGames.count >= 2 {
                    //Vérifie les jeux dispo et les stocks
                    audrey.userConnectedGame = [allGames[0]]
                    lulu.userConnectedGame = [allGames[1]]
                }
                
                do {
                    try context.save()
                    print("Utilisateurs de démonstration enregistrés !")
                } catch {
                    print("Erreur lors de l'enregistrement : \(error.localizedDescription)")
                }
            }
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
