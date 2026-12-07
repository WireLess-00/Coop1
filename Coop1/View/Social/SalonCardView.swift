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
    
    var body: some View {
        
        VStack (alignment: .leading, spacing: 4) {
            
            HStack {
                
                Text(salon.salonName)
                    .font(.headline)
                    .foregroundStyle(.bg)
                
                Spacer()
                
                Text(salon.isOpen ? "Ouvert" : "Fermé")
                    .font(.caption)
                    .padding(.horizontal)
                    .background(salon.isOpen ? Color.green.opacity(0.25) : Color.red.opacity(0.25))
                    .foregroundStyle(salon.isOpen ? Color.green : Color.red)
                    .clipShape(Capsule())
                
            }//fin de ma hstack topcard
            
            HStack (spacing: 12) {
                
                //Coucou Lucie je t'ai justes mise ton image en mode Async car j'ai changer le DataGameimage en URL <3
                //J'ai aussi mise dans ta préview L'URL Du Jeu
                AsyncImage(url: salon.salonGame.gameImage) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Image(systemName: "gamecontroller.fill")
                        .foregroundStyle(.darkpurple)
                }
                .frame(width: 60, height: 60)
                .background(Color.white)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                VStack (alignment: .leading, spacing: 4) {
                    
                    Text(salon.salonGame.gameName)
                        .font(.subheadline)
                        .foregroundStyle(.bg)
                    
                    Text("\(salon.salonLanguage) - \(salon.salonMood) - Créé par \(salon.salonCreator.userPseudo)")
                        .font(.caption2)
                    
                }//fin de vstack descrip
                
            }//fin de hstack
            
            HStack {
                
                Text("\(salon.salonUsers.count) / \(salon.salonMaxPlayers) Joueurs")
                    .font(.caption2)
                    .bold()
                
                Spacer()
                
                Text("\(salon.placesDisponibles) places disponibles")
                    .font(.caption2)
                
            }//fin de hstack joueurs
            
            //barre de progress
            ProgressView(
                value: Double(salon.salonUsers.count),
                total: Double(max(1, salon.salonMaxPlayers))
            )
            .tint(.darkpurple)
                
//                NavigationLink {
//                    
//                    SocialDetailView(salon: salon)
//                    
//                } label: {
//                
//                Text("Rejoindre")
//                    .font(.headline)
//                    .foregroundStyle(.darkwhite)
//                    .frame(maxWidth: .infinity)
//                    .padding(.vertical, 4)
//                    .background(Color.darkpurple)
//                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
//            }
//            .disabled(!salon.isOpen)
//            .opacity(salon.isOpen ? 1 : 0.5)
//            .padding(.top, 5)
            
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
        gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6w51.jpg",
        gameDescription: "Jeu de construction et d'aventure.",
        gameGenres: [.adventure],
        gameReleaseYear: 2011,
        gameStudio: "Mojang Studios",
        gameMood: [.fun, .chill],
        gameMultiOrSolo: [.solo, .multi],
        gameEstimatedTime: 90,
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
