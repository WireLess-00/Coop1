//
//  Coop1App.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

@main
struct Coop1App: App {
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(.dark)
        }
        .modelContainer(for: [User.self, Game.self, Salon.self]) // Permet à toute les vues d'avoir accès à la base données, donc à mettre aussi dans les preview
    }
}
