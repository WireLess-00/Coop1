//
//  TabView.swift
//  Coop1
//
//  Created by Apprenant 29 on 01/12/2026.
//

import SwiftUI
import UIKit

struct TabuView: View {
    @State private var selectedTab = 2 // Affiche Hub en 1er

    var body: some View {
        //Relie l'onglet selectionné à la variable : selectedTab
        TabView(selection: $selectedTab) {
            DiscoverView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Découvrir")
                }
                .tag(0)
            // Associe une valeur unique, permet d'identitifier chaque vue

            SocialView()
                .tabItem {
                    Image(systemName: "person.3")
                    Text("Social")
                }
                .tag(1)
            // Ici je passe selectedTab à HubView pour quelle puisse l'utiliser et le transmettre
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

            ProfileView()
                .tabItem {
                    Image(systemName: "person")
                    Text("Profil")
                }
                .tag(4)
        }
        .tint(.darkpurple)
    }
}

#Preview {
    TabuView()
        .preferredColorScheme(.dark)
}
