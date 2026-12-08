//
//  SalonCardView.swift
//  Coop1
//
//  Created by Apprenant 29 on 02/12/2026.
//

import SwiftUI
import SwiftData

struct SalonCardView: View {
    
    var salon: Salon
    
    @Query private var utilisateurs: [User]
    var joueursDuSalon: [User] {
        salon.salonUserIDs.compactMap { id in
            utilisateurs.first(where: { $0.userId == id })
        }
    }
    
    //Vérifier la langue du salon
    var isFrench: Bool {
        
        //On recup la langue du salon sélectionné
        let langue = salon.salonLanguage
            .trimmingCharacters(in: .whitespacesAndNewlines) //Supprime les espaces inutiles
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "fr_FR")) //Ignore les acccents et les différences entre maj et min
        
        return langue == "francais"
        //Renvoie true si c'est français
    }
    
    var body: some View {
        
        VStack (alignment: .leading, spacing: 4) {
            
            HStack {
                
                Text(salon.salonName)
                    .font(.headline)
                    .foregroundStyle(.bg)
                    .lineLimit(1)
                    .truncationMode(.tail)
                
                Spacer(minLength: 8)
                
                Text(salon.isOpen ? (isFrench ? "Ouvert" : "Open") : (isFrench ? "Fermé" : "Closed"))
                    .font(.caption)
                    .padding(.horizontal)
                    .background(salon.isOpen ? Color.green.opacity(0.25) : Color.red.opacity(0.25))
                    .foregroundStyle(salon.isOpen ? Color.green : Color.red)
                    .clipShape(Capsule())
                
            }//fin de ma hstack topcard
            
            HStack (spacing: 12) {
                
                //Coucou Lucie je t'ai justes mise ton image en mode Async car j'ai changer le DataGameimage en URL <3
                //J'ai aussi mise dans ta préview L'URL Du Jeu
                AsyncImage(url: salon.salonGame.gameLogo) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    Image(systemName: "gamecontroller.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.darkpurple)
                        .padding(8)
                }
                .frame(width: 50, height: 40)
                .clipped()
                
                VStack (alignment: .leading, spacing: 4) {
                    
                    Text(salon.salonGame.gameName)
                        .font(.subheadline)
                        .foregroundStyle(.bg)
                        .lineLimit(1)
                    
                    Text(isFrench ? "\(salon.salonLanguage) - \(salon.salonMood) - Créé par \(salon.salonCreator.userPseudo)" : "\(salon.salonLanguage) - \(salon.salonMood) - Created by \(salon.salonCreator.userPseudo)")
                        .font(.caption2)
                        .foregroundStyle(.bg)
                        .lineLimit(2)
                    
                }//fin de vstack descrip
                
            }//fin de hstack
            
            HStack {
                
                Text("\(joueursDuSalon.count) / \(salon.salonMaxPlayers) " + (isFrench ? "Joueurs" : "Players"))
                    .font(.caption2)
                    .foregroundStyle(.bg)
                    .bold()
                
                Spacer()
                
                Text("\(salon.placesDisponibles) " + (isFrench ? "places disponibles" : "spots available"))
                    .font(.caption2)
                    .foregroundStyle(.bg)
                
            }//fin de hstack joueurs
            
            //barre de progress
            ProgressView(
                value: Double(joueursDuSalon.count),
                total: Double(max(1, salon.salonMaxPlayers))
            )
            .tint(.darkpurple)
                
                NavigationLink {
                    
                    SocialDetailView(salon: salon)
                    
                } label: {
                
                    Text(isFrench ? "Rejoindre" : "Join")
                    .font(.headline)
                    .foregroundStyle(.darkwhite)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(Color.darkpurple)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
            }
            .disabled(!salon.isOpen)
            .opacity(salon.isOpen ? 1 : 0.5)
            .padding(.top, 6)
            
        }//fin de ma vstack card
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.darkwhite)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        
    }
}

#Preview {
    let game = Game(
        gameName: "Minecraft",
        gamePlatforms: [.ps5, .ps4, .pc],
        gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8fu7.jpg",
        gameLogo: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png",
        gameDescription: "Jeu de tir en équipe rapide.",
        gameGenres: [.adventure],
        gameReleaseYear: 2011,
        gameStudio: "Mojang",
        gameMood: [.chill],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 60,
        gameRating: 10
    )

    let user = User(
        userMail: "test@mail.com",
        userPseudo: "Lulubellule",
        userPassword: "1234",
        userAvatar: "",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill !"
    )

    let salon = Salon(
        salonName: "Survie entre amis",
        salonLanguage: "Français",
        salonMood: "Chill",
        salonMaxPlayers: 8,
        salonUsers: [user, user],
        salonCreator: user,
        salonGame: game
    )

    NavigationStack {
        ZStack {
            Color.bg.ignoresSafeArea()

            SalonCardView(salon: salon)
                .padding()
        }
    }
    .modelContainer(
        for: [Salon.self, Game.self, User.self],
        inMemory: true
    )
}
