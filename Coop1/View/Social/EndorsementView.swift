//
//  EndorsementView.swift
//  Coop1
//
//  Created by Apprenant 29 on 09/12/2026.
//

import SwiftUI


struct EndorsementView: View {

    // Liste des joueurs du salon
    var joueurs: [User]

    // Langue du salon
    var isFrench: Bool

    // Fonction pour ajouter un endorsement
    var onEndorse: (User) -> Void

    // Fermer la pop-up
    @Environment(\.dismiss) private var dismiss

    // Garder en mémoire les joueurs déjà endorsés
    @State private var joueursEndorses: Set<UUID> = []

    var body: some View {

        ZStack {

            Color.bg.ignoresSafeArea()

            VStack(spacing: 16) {

                HStack {

                    VStack(alignment: .leading, spacing: 4) {

                        Text(isFrench
                             ? "Souhaites-tu recommander un joueur ?"
                             : "Would you like to endorse a player?")
                            .font(.subheadline)
                            .foregroundStyle(.darkwhite)
                        
                        // Texte facultatif
                        Text(isFrench
                             ? "Les recommandations sont facultatives. Tu peux fermer cette fenêtre pour quitter le salon."
                             : "Endorsements are optional. Close this window to leave the room.")
                            .font(.caption2)
                            .foregroundStyle(.darkwhite.opacity(0.7))
                    }

                    Spacer()

                    // Croix pour fermer
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .tint(.red)
                            .padding(12)
                            .background(Color.darkwhite)
                            .clipShape(Circle())
                    }
                    
                }

                ScrollView {

                    VStack(spacing: 12) {

                        ForEach(joueurs, id: \.userId) { joueur in

                            HStack(spacing: 12) {

                                if joueur.userAvatar.hasPrefix("http") {

                                    AsyncImage(url: URL(string: joueur.userAvatar)) { image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    } placeholder: {
                                        Image(systemName: "person.fill")
                                            .foregroundStyle(.darkpurple)
                                    }
                                    .frame(width: 42, height: 42)
                                    .clipShape(Circle())

                                } else {

                                    Image(systemName: joueur.userAvatar.isEmpty
                                          ? "person.fill"
                                          : joueur.userAvatar)
                                        .frame(width: 42, height: 42)
                                        .foregroundStyle(.darkpurple)
                                }

                                //Pseudo et score
                                VStack(alignment: .leading, spacing: 4) {

                                    Text(joueur.userPseudo)
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundStyle(.bg)

                                    Text(isFrench ? "\(joueur.userEndorse) recommandations" : "\(joueur.userEndorse) endorsements")
                                        .font(.caption2)
                                        .foregroundStyle(.bg.opacity(0.6))
                                }

                                Spacer()

                                //Bouton endorsement
                                Button {

                                    if !joueursEndorses.contains(joueur.userId) {

                                        onEndorse(joueur)

                                        joueursEndorses.insert(joueur.userId)
                                    }

                                } label: {

                                    HStack(spacing: 5) {

                                        Image(systemName:
                                            joueursEndorses.contains(joueur.userId)
                                            ? "checkmark"
                                            : "hand.thumbsup.fill"
                                        )

                                        Text(joueursEndorses.contains(joueur.userId)
                                             ? (isFrench ? "Liké!" : "Like!")
                                             : "+1")
                                    }
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background {
                                        Capsule()
                                            .fill(
                                                joueursEndorses.contains(joueur.userId)
                                                ? Color.green
                                                : Color.darkpurple
                                            )
                                    }
                                    .foregroundStyle(.darkwhite)
                                }
                                
                            }
                            .padding(12)
                            .background(Color.darkwhite)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                    }
                }

            }
            .padding()
        }
    }
}

#Preview {
    let joueurs = [
        User(
            userMail: "audrey@mail.com",
            userPseudo: "Audrey",
            userPassword: "1234",
            userAvatar: "person.fill",
            userIsConnected: false,
            userGames: [],
            userFriends: [],
            userTitle: [.chill],
            userEndorse: 45,
            userBio: "Joueuse chill"
        ),

        User(
            userMail: "marjorie@mail.com",
            userPseudo: "Marjorie",
            userPassword: "1234",
            userAvatar: "person.fill",
            userIsConnected: false,
            userGames: [],
            userFriends: [],
            userTitle: [.mentor],
            userEndorse: 89,
            userBio: "Joueuse expérimentée"
        ),

        User(
            userMail: "ben@mail.com",
            userPseudo: "Ben",
            userPassword: "1234",
            userAvatar: "person.fill",
            userIsConnected: false,
            userGames: [],
            userFriends: [],
            userTitle: [.comp],
            userEndorse: -5,
            userBio: "Joueur compétitif"
        )
    ]

    EndorsementView(
        joueurs: joueurs,
        isFrench: true,
        onEndorse: { joueur in
            joueur.userEndorse += 1
        }
    )
}

