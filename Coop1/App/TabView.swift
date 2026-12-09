//
//  TabView.swift
//  Coop1
//
//  Created by Apprenant 29 on 01/12/2026.
//

import SwiftUI
import SwiftData

struct TabuView: View {
    @State private var selectedTab = 2 // Affiche Hub en 1er
    
    // Récupère l'utilisateur connecté
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    
    var body: some View {
        TabView(selection: $selectedTab) {
            DiscoverView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Découvrir")
                }
                .tag(0)
            
            SocialView()
                .tabItem {
                    Image(systemName: "person.3")
                    Text("Social")
                }
                .tag(1)
            
            HubView(selectedTab: $selectedTab)
                .tabItem {
                    Image(systemName: "house")
                    Text("Hub")
                }
                .tag(2)
            
            LibraryView()
                .tabItem {
                    Image(systemName: "gamecontroller")
                    Text("Jeux")
                }
                .tag(3)
            
            // Remplace ProfileView() par OwnerProfileView(user:)
            if let currentUser = connectedUsers.first {
                OwnerProfileView(user: currentUser)
                    .tabItem {
                        Image(systemName: "person")
                        Text("Profil")
                    }
                    .tag(4)
            } else {
                // Sécurité au cas où personne n'est connecté
                SignInView()
                    .tabItem {
                        Image(systemName: "person")
                        Text("Profil")
                    }
                    .tag(4)
            }
        }
        .tint(.darkpurple)
    }
}

#Preview {
    TabuView()
        .preferredColorScheme(.dark)
}
