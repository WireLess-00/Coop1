//
//  OwnerProfileView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct OwnerProfileView: View {
    @Environment(\.modelContext) var context
    @Query var allUsers: [User]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    var connectedUsers: [User]

    @State var showEdit = false
    @State var showFriends = false
    @State var showLogoutAlert = false
    @State var selectedFriend: User?

    var user: User? {
        connectedUsers.first
    }

    // 3 colonnes pour la grille des jeux
    let gameColumns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bg.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 24) {

                        // bouton modifier en haut à droite
                        HStack {
                            Spacer()

                            Button {
                                showEdit = true
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: "person.crop.circle.badge.checkmark")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text("Modifier le profil")
                                        .font(.system(size: 13, weight: .semibold))
                                }
                                .foregroundColor(.darkwhite)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 9)
                                .background(Color.darkpurple.opacity(0.6))
                                .clipShape(Capsule())
                                .overlay(Capsule().stroke(Color.white.opacity(0.2), lineWidth: 1))
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 10)

                        if let user = user {
                            VStack(spacing: 16) {
                                ProfileAvatarView(user: user, fontSize: 20)
                                    .frame(width: 110, height: 110)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(Color.darkwhite.opacity(0.2), lineWidth: 2))

                                Text(user.userPseudo)
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundColor(.darkwhite)
                            }

                            HStack(spacing: 40) {
                                friendsStatButton(user: user)
                                ProfileStatBlock(value: user.userEndorse, label: "Recommandations")
                                ProfileStatBlock(value: user.userGames.count, label: "Jeux")
                            }

                            if showFriends && !user.userFriends.isEmpty {
                                friendsSection(user: user)
                            }

                            if !user.userBio.isEmpty {
                                VStack(spacing: 8) {
                                    Text("Bio")
                                        .font(.system(size: 18, weight: .semibold))
                                        .foregroundColor(.darkwhite)
                                    Text(user.userBio)
                                        .font(.system(size: 14))
                                        .foregroundColor(.darkwhite.opacity(0.85))
                                        .multilineTextAlignment(.center)
                                        .lineSpacing(4)
                                        .frame(maxWidth: .infinity)
                                        .padding(.horizontal, 40)
                                }
                            }

                            VStack(spacing: 12) {
                                Text("Badges")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.darkwhite)

                                if user.userTitle.isEmpty {
                                    Text("Aucun badge")
                                        .font(.system(size: 13))
                                        .foregroundColor(.gray)
                                } else {
                                    HStack(spacing: 8) {
                                        ForEach(user.userTitle, id: \.self) { title in
                                            ProfileBadgeView(title: title)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }

                            // grille des jeux de l'utilisateur
                            VStack(spacing: 12) {
                                Text("Mes Jeux")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.darkwhite)
                                    .frame(maxWidth: .infinity)

                                if !user.userGames.isEmpty {
                                    LazyVGrid(columns: gameColumns, spacing: 14) {
                                        ForEach(user.userGames) { game in
                                            NavigationLink {
                                                LibraryDetailView(game: game)
                                            } label: {
                                                gameCard(game)
                                            }
                                            .buttonStyle(.plain)
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                        }

                        // bouton déconnexion tout en bas
                        Button {
                            showLogoutAlert = true
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "arrow.right.square")
                                Text("Déconnexion")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.darkwhite)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.red.opacity(0.6))
                            .clipShape(Capsule())
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 12)
                        .padding(.bottom, 30)
                    }
                    .padding(.top, 20)
                }
            }
        }
        .sheet(isPresented: $showEdit) {
            if let user = user { EditProfileSheet(user: user) }
        }
        .sheet(item: $selectedFriend) { friend in
            FriendProfileView(friend: friend)
        }
        .alert("Se déconnecter ?", isPresented: $showLogoutAlert) {
            Button("Annuler", role: .cancel) {}
            Button("Se déconnecter", role: .destructive) {
                logout()
            }
        } message: {
            Text("Tu seras ramené à l'écran de connexion. Tes données sont conservées.")
        }
    }
}
