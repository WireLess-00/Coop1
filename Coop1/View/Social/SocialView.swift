//
//  SocialView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct SocialView: View {

    //recupère les données de salons et création d'une variable qui va recup ce que l'utilisateur recherche
    @Query private var salons: [Salon]
    @State private var searchText = ""
        
        var body: some View {
            
            NavigationStack {
                
                ZStack {
                    
                    Color.bg
                        .ignoresSafeArea()
                    
                    VStack {
                        
                        HStack (spacing: 12){
                            
                            HStack {
                                
                                //searchbar
                                Image(systemName: "magnifyingglass")
                                
                                ZStack(alignment: .leading) {
                                    
                                    if searchText.isEmpty {
                                        Text("Rechercher un salon...")
                                            .foregroundStyle(.darkwhite)
                                    }
                                    
                                    TextField("", text: $searchText)
                                        .foregroundStyle(.darkwhite)
                                }
                                
                            }//fin de ma hstack searchbar
                            .padding()
                            .background(Color.gray.opacity(0.25))
                            .foregroundStyle(.darkwhite)
                            .clipShape(Capsule())
                            
                            //historique
                            NavigationLink {
                                
                                HistoryView()
                                
                            } label: {
                                
                                Image(systemName: "clock.arrow.circlepath")
                                    .font(.title2)
                                    .foregroundStyle(.darkwhite)
                                    .padding()
                                    .background(Color.gray.opacity(0.25))
                                    .clipShape(Circle())
                            }
                            
                        }//fin de ma hstack
                        .padding(.horizontal)
                        
                        ScrollView {
                            
                            VStack(spacing: 8) {
                                
                                ForEach(salons, id: \.salonID) {salon in
                                    
                                    SalonCardView(salon: salon)
                                    
                                }
                            }
                            .padding()
                        }
                        
                    }//fin de ma vstack
                    
                }//fin de ma zstack
                
            }//fin de ma navstack
            
        }
    }

#Preview {
    let schema = Schema([
        Salon.self,
        Game.self,
        User.self
    ])

    let configuration = ModelConfiguration(
        isStoredInMemoryOnly: true
    )

    let container = try! ModelContainer(
        for: schema,
        configurations: [configuration]
    )

    let minecraft = Game(
        gameName: "Minecraft",
        gamePlatforms: [.pc],
        gameImage: "minecraft",
        gameLogo: ",",
        gameDescription: "Jeu de construction",
        gameGenres: [.adventure],
        gameReleaseYear: 2011,
        gameStudio: "Mojang",
        gameMood: [.chill],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 60,
        gameRating: 10
    )

    let lulu = User(
        userMail: "lulu@mail.com",
        userPseudo: "Lulubellule",
        userPassword: "1234",
        userAvatar: "avatar",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill !"
    )

    let salonMinecraft = Salon(
        salonName: "Soirée Minecraft",
        salonLanguage: "Français",
        salonMood: "Chill",
        salonMaxPlayers: 2,
        salonUsers: [lulu],
        salonGame: minecraft
    )

    container.mainContext.insert(salonMinecraft)

    return SocialView()
        .modelContainer(container)
}
