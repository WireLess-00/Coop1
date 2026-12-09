//
//  SettingsView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Query private var users: [User]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]
    
    var currentUser: User? {
        connectedUsers.first
    }
    
    @State private var showDeleteConfirmation = false
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("Paramètres")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.darkwhite)
                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)
                .padding(.bottom, 24)
                
                // Section Compte
                VStack(alignment: .leading, spacing: 0) {
                    Text("COMPTE")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.darkwhite.opacity(0.5))
                        .padding(.horizontal, 24)
                        .padding(.bottom, 12)
                    
                    // Info user
                    if let user = currentUser {
                        HStack(spacing: 14) {
                            Circle()
                                .fill(Color.darkpurple)
                                .frame(width: 44, height: 44)
                                .overlay(
                                    Text(String(user.userPseudo.prefix(1)))
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundColor(.darkwhite)
                                )
                            
                            VStack(alignment: .leading, spacing: 2) {
                                Text(user.userPseudo)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.darkwhite)
                                Text(user.userMail)
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 16)
                        
                        Rectangle()
                            .fill(Color.darkwhite.opacity(0.1))
                            .frame(height: 1)
                            .padding(.horizontal, 24)
                    }
                    
                    // Bouton Déconnexion
                    Button {
                        users.forEach { $0.userIsConnected = false }
                        try? context.save()
                        dismiss()
                    } label: {
                        HStack {
                            Image(systemName: "arrow.right.square")
                                .font(.system(size: 16))
                            Text("Se déconnecter")
                                .font(.system(size: 15))
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 12))
                        }
                        .foregroundColor(.darkwhite)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 16)
                    }
                    
                    Rectangle()
                        .fill(Color.darkwhite.opacity(0.1))
                        .frame(height: 1)
                        .padding(.horizontal, 24)
                    
                    // Bouton Supprimer
                    Button {
                        showDeleteConfirmation = true
                    } label: {
                        HStack {
                            Image(systemName: "trash")
                                .font(.system(size: 16))
                            Text("Supprimer le compte")
                                .font(.system(size: 15))
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 12))
                        }
                        .foregroundColor(.red)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 16)
                    }
                }
                .background(Color.darkwhite.opacity(0.05))
                .cornerRadius(16)
                .padding(.horizontal, 20)
                
                Spacer()
            }
        }
        .alert("Supprimer le compte ?", isPresented: $showDeleteConfirmation) {
            Button("Annuler", role: .cancel) {}
            Button("Supprimer", role: .destructive) {
                if let user = currentUser {
                    context.delete(user)
                    try? context.save()
                    dismiss()
                }
            }
        } message: {
            Text("Cette action est irréversible. Toutes tes données seront perdues.")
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
    return SettingsView()
        .modelContainer(container)
}
