//
//  RootView.swift
//  Coop1
//
//  Created by apprenant84 on 03/12/2026.
//

import SwiftUI
import SwiftData

struct RootView: View {
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    
    @State private var selectedTab = 2
    
    var body: some View {
        Group {
            if connectedUsers.isEmpty {
                SignInView()
            } else {
                TabuView()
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
