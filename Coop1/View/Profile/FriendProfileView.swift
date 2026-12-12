//
//  FriendProfileView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct FriendProfileView: View {
    @Environment(\.modelContext) var context
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    var connectedUsers: [User]

    let friend: User

    // états d'affichage et popups
    @State var showFriends = false
    @State var showReportAlert = false
    @State var showFriendAlert = false

    var currentUser: User? {
        connectedUsers.first
    }

    var isAlreadyFriend: Bool {
        guard let current = currentUser else { return false }
        return current.userFriends.contains { $0.userId == friend.userId }
    }

    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {

                    // boutons en haut à gauche : ajouter/retirer ami et signaler
                    HStack(spacing: 12) {
                        Button {
                            showFriendAlert = true
                        } label: {
                            Image(systemName: isAlreadyFriend ? "person.crop.circle.badge.xmark" : "person.crop.circle.badge.plus")
                                .font(.system(size: 18))
                                .foregroundColor(.darkwhite)
                                .frame(width: 40, height: 40)
                                .background(Color.darkpurple.opacity(0.4))
                                .clipShape(Circle())
                        }

                        Button {
                            showReportAlert = true
                        } label: {
                            Image(systemName: "flag")
                                .font(.system(size: 18))
                                .foregroundColor(.darkwhite)
                                .frame(width: 40, height: 40)
                                .background(Color.red.opacity(0.6))
                                .clipShape(Circle())
                        }

                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 10)

                    // avatar et pseudo
                    VStack(spacing: 16) {
                        avatarView(for: friend)
                            .frame(width: 110, height: 110)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.darkwhite.opacity(0.2), lineWidth: 2))

                        Text(friend.userPseudo)
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.darkwhite)
                    }

                    // stats : cliquer sur amis ouvre/ferme la liste dessous
                    HStack(spacing: 40) {
                        friendsStatButton
                        statBlock(friend.userEndorse, "Endorsements")
                        statBlock(friend.userGames.count, "Jeux")
                    }

                    if showFriends && !friend.userFriends.isEmpty {
                        friendsSection
                    }

                    if !friend.userBio.isEmpty {
                        VStack(spacing: 8) {
                            Text("Bio")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.darkwhite)
                            Text(friend.userBio)
                                .font(.system(size: 14))
                                .foregroundColor(.darkwhite.opacity(0.85))
                                .multilineTextAlignment(.center)
                                .lineSpacing(4)
                                .frame(maxWidth: .infinity)
                                .padding(.horizontal, 40)
                        }
                    }

                    // badges
                    VStack(spacing: 12) {
                        HStack(spacing: 8) {
                            Spacer()
                            Text("Badges")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.darkwhite)
                            Spacer()
                        }

                        if friend.userTitle.isEmpty {
                            Text("Aucun badge")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                        } else {
                            HStack(spacing: 8) {
                                ForEach(friend.userTitle, id: \.self) { title in
                                    badgeView(title: title)
                                }
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }

                    // liste des jeux (ligne fixe si <= 3, sinon scroll horizontal)
                    VStack(spacing: 12) {
                        Text("Biblioth\u{E8}que")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.darkwhite)
                            .frame(maxWidth: .infinity)

                        if !friend.userGames.isEmpty {
                            if friend.userGames.count <= 3 {
                                HStack(spacing: 14) {
                                    ForEach(friend.userGames) { game in
                                        gameCard(game)
                                    }
                                }
                                .frame(maxWidth: .infinity)
                            } else {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 14) {
                                        ForEach(friend.userGames) { game in
                                            gameCard(game)
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                        }
                    }

                    Spacer().frame(height: 40)
                }
                .padding(.top, 20)
            }
        }
        .alert(isAlreadyFriend ? "Retirer cet ami ?" : "Ajouter cet ami ?", isPresented: $showFriendAlert) {
            Button("Annuler", role: .cancel) {}
            Button(isAlreadyFriend ? "Retirer" : "Ajouter", role: .destructive) {
                toggleFriend()
            }
        } message: {
            Text(isAlreadyFriend
                ? "\(friend.userPseudo) sera retiré de ta liste d'amis."
                : "\(friend.userPseudo) sera ajouté à ta liste d'amis.")
        }
        .alert("Signaler ce profil ?", isPresented: $showReportAlert) {
            Button("Annuler", role: .cancel) {}
            Button("Signaler", role: .destructive) {
                reportUser()
            }
        } message: {
            Text("Ton signalement est anonyme. L'endorsement de \(friend.userPseudo) sera réduit.")
        }
    }
}
