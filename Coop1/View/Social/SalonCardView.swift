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
        
        VStack (alignment: .leading, spacing: 8) {
            
            HStack {
                
                Text(salon.salonName)
                    .font(.headline)
                    .foregroundStyle(.bg)
                
                Spacer()
                
                Text(salon.isOpen ? "Ouvert" : "Fermé")
                    .font(.caption)
                    .padding(8)
                    .background(salon.isOpen ? Color.green.opacity(0.25) : Color.red.opacity(0.25))
                    .foregroundStyle(salon.isOpen ? Color.green : Color.red)
                    .clipShape(Capsule())
                
            }//fin de ma hstack topcard
            
            HStack (spacing: 12) {
                
                Image(salon.salonGame.gameImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                VStack (alignment: .leading, spacing: 4) {
                    
                    Text(salon.salonGame.gameName)
                        .font(.subheadline)
                        .foregroundStyle(.bg)
                    
                    Text(salon.salonLanguage)
                        .font(.caption)
                        .foregroundStyle(.bg.opacity(0.75))
                    
                    Text(salon.salonMood)
                        .font(.caption)
                        .foregroundStyle(.bg.opacity(0.75))
                    
                }//fin de vstack descrip
                
            }//fin de hstack
            
            HStack {
                
                Text("Joueurs")
                    .font(.caption)
                    .bold()
                    .foregroundStyle(.bg)
                
                Spacer()
                
                Text("\(salon.salonUsers.count) / \(salon.salonMaxPlayers)")
                    .font(.caption2)
                    .foregroundStyle(.bg)
                
            }//fin de hstack joueurs
            
            HStack {
                
                Text("Places disponibles")
                    .font(.caption)
                    .bold()
                    .foregroundStyle(.bg)
                
                Spacer()
                
                Text("\(salon.placesDisponibles) places")
                    .font(.caption2)
                
            }//fin de ma hstack infos
            
            //barre de progress
            ProgressView(
                value: Double(salon.salonUsers.count),
                total: Double(max(1, salon.salonMaxPlayers))
            )
            .tint(.darkpurple)
            
            NavigationLink {
                
                SocialDetailView()
                
            } label: {
                
                Text("Rejoindre")
                    .font(.headline)
                    .foregroundStyle(.darkwhite)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 4)
                    .background(Color.darkpurple)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
            }
            .disabled(!salon.isOpen)
            .opacity(salon.isOpen ? 1 : 0.5)
            
        }//fin de ma vstack card
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.darkwhite)
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

//#Preview {
//    let jeuTest = Game(
//        gameName: "Minecraft",
//        gamePlateforms: [.pc],
//        gameImage: "minecraft",
//        gameDescription: "Jeu de construction",
//        gameGenres: [.adventure],
//        gameReleaseYear: 2011,
//        gameStudio: "Mojang",
//        gameMood: "Détente",
//        gameMultiOrSolo: "Multijoueur",
//        gameEstimatedTime: 60
//    )
//
//    let salonTest = Salon(
//        salonName: "Soirée Minecraft",
//        salonLanguage: "Français",
//        salonMood: "Chill",
//        salonMaxPlayers: 5,
//        salonUsers: [],
//        salonGame: jeuTest
//    )
//
//        SalonCardView(salon: salonTest)
//            .padding()
//
//}
