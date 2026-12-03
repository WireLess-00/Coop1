//
//  HubBView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct HubView: View {
    @Binding var selectedTab: Int
    @Query private var users: [User]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    @Environment(\.modelContext) private var context
    @State private var isSheetPresented = false
    
    var currentUser: User? {
        connectedUsers.first
    }
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color.bg
                    .ignoresSafeArea()
                VStack {
                    HStack {
                        Text("Hub")
                            .font(.system(size: 35, weight: .bold))
                            .foregroundStyle(.darkwhite)
                        Spacer()
                        if let user = currentUser {
                            ButtonProfileView(user: user, selectedTab: $selectedTab)
                        }        // supprimé  le else a cause du @Query(filter: qui récup le vrai utilisateur connecté
                        ZStack(alignment: .topTrailing) {
                            NavigationLink(destination: NotificationDetailView()) {
                                Image(systemName: "bell")
                                    .font(.system(size: 28, weight: .regular))
                                    .foregroundColor(.darkwhite)
                                if !notifications.isEmpty {
                                    Circle()
                                        .fill(.darkpurple)
                                        .stroke(.bg, lineWidth: 1.5)
                                        .frame(width: 8, height: 8)
                                        .offset(x: -20, y: -6)
                                }
                            }
                        }
                    }
                    .padding()
                    
                    Spacer()
                    
                    Button("Se déconnecter") {
                        users.forEach { $0.userIsConnected = false }
                        try? context.save()                     // boutton déconnexion :D
                        print("DÉCONNEXION - Tous les users sont maintenant déconnectés")
                    }
                    .foregroundColor(.red)
                    
                    Spacer()
                    
                    Button("Afficher les users") {
                        for user in users {
                            print(user.userPseudo, user.userMail, user.userPassword)
                        }
                    }
                    .foregroundColor(.gray)
                    .font(.caption)
                    .padding(.bottom, 20)
                }
            }
        }
    }
}
