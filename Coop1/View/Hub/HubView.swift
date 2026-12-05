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
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var selectedTab = 0

    HubView(selectedTab: $selectedTab)
        .modelContainer(for: [User.self, Game.self], inMemory: true) { result in
            guard case .success(let container) = result else { return }
            container.mainContext.insert(User(
                userMail: "a@b.com",
                userPseudo: "Test",
                userPassword: "123",
                userAvatar: "https://static.nationalgeographic.fr/files/styles/image_3200/public/frog01_0.webp?w=760&h=505",
                userIsConnected: true,
                userGames: [],
                userFriends: [],
                userTitle: [],
                userEndorse: 0,
                userBio: ""
            ))
        }
}
