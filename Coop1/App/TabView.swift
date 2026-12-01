//
//  TabView.swift
//  Coop1
//
//  Created by Apprenant 29 on 01/12/2026.
//

import SwiftUI
import UIKit

struct TabuView: View {
    
    var body: some View {

            TabView {
                DiscoverView()
                    .tabItem {
                        Image(systemName: "magnifyingglass")
                        Text("Découvrir")
                    }
                SocialView()
                    .tabItem {
                        Image(systemName: "person.3")
                        Text("Social")
                    }
                HubView()
                    .tabItem {
                        Image(systemName: "house")
                        Text("Hub")
                    }
                LibraryView()
                    .tabItem {
                        Image(systemName: "gamecontroller")
                        Text("Jeux")
                    }
                ProfileView()
                    .tabItem {
                        Image(systemName: "person")
                        Text("Profil")
                    }
            }
            .tint(.darkpurple)
    }
}

#Preview {
    TabuView()
        //.preferredColorScheme(.dark)
}
