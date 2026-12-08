//
//  ProfileView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @Environment(\.modelContext) private var context
    @Query private var users: [User]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    
    var currentUser: User? {
        connectedUsers.first
    }
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            if let user = currentUser {
                VStack(spacing: 16) {
                    Spacer()
                    
                    Circle()
                        .fill(Color.darkpurple)
                        .frame(width: 110, height: 110)
                        .overlay(
                            Text(String(user.userPseudo.prefix(1)))
                                .font(.system(size: 44, weight: .bold))
                                .foregroundColor(.darkwhite)
                        )
                    
                    Text(user.userPseudo)
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.darkwhite)
                    
                    Text(user.userBio.isEmpty ? "Aucune bio" : user.userBio)
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                    
                    if !user.userTitle.isEmpty {
                        Text(user.userTitle.map { $0.rawValue }.joined(separator: ", "))
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.darkwhite)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            .background(Color.darkpurple.opacity(0.4))
                            .cornerRadius(15)
                    }
                    
                    HStack(spacing: 6) {
                        Image(systemName: "hand.thumbsup.fill")
                        Text("\(user.userEndorse) endorsements")
                    }
                    .font(.system(size: 14))
                    .foregroundColor(.darkpurple)
                    
                    Spacer()
                    
                    Button("Se déconnecter") {
                        users.forEach { $0.userIsConnected = false }
                        try? context.save()
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.darkwhite)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 12)
                    .background(Color.darkpurple)
                    .cornerRadius(25)
                    
                    Button("Supprimer le compte") {
                        context.delete(user)
                        try? context.save()
                    }
                    .font(.system(size: 14))
                    .foregroundColor(.red)
                    .padding(.bottom, 30)
                }
            } else {
                Text("Aucun utilisateur connecté")
                    .foregroundColor(.darkwhite)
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
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill"
    )
    container.mainContext.insert(user)
    return ProfileView()
        .modelContainer(container)
}
