
import SwiftUI
import SwiftData

struct SocialView: View {

    // Récupération des données SwiftData
    @Environment(\.modelContext) private var context
    @Query private var salons: [Salon]

    @State private var searchText = ""

    // Filtrer les salons selon la recherche
    var salonsFiltres: [Salon] {
        salons.filter { salon in
            searchText.isEmpty ||
            salon.salonName.localizedCaseInsensitiveContains(searchText) ||
            salon.salonGame.gameName.localizedCaseInsensitiveContains(searchText)
        }
    }

    // Regrouper les salons par jeu
    var salonsParJeu: [String: [Salon]] {
        Dictionary(grouping: salonsFiltres) {
            $0.salonGame.gameName
        }
    }
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Color.bg.ignoresSafeArea()

                VStack {
                    
                    // Barre de recherche et historique
                    HStack(spacing: 12) {
                        
                        HStack {
                            
                            Image(systemName: "magnifyingglass")

                            ZStack(alignment: .leading) {
                                
                                if searchText.isEmpty {
                                    Text("Rechercher un salon...")
                                        .foregroundStyle(.darkwhite)
                                    
                                }

                                TextField("", text: $searchText)
                                    .foregroundStyle(.darkwhite)
                                
                            }
                            
                        }
                        .padding()
                        .background(Color.gray.opacity(0.25))
                        .foregroundStyle(.darkwhite)
                        .clipShape(Capsule())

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
                        
                    }
                    .padding(.horizontal)

                    // Liste des salons regroupés par jeu
                    ScrollView {
                        
                        VStack(alignment: .leading, spacing: 8) {
                            
                            if salonsFiltres.isEmpty {
                                Text("Aucun salon disponible pour le moment.")
                                    .foregroundStyle(.darkwhite)
                                    .frame(maxWidth: .infinity)
                                    .padding(.top, 32)
                                
                            }
                            
                            ForEach(salonsParJeu.keys.sorted(), id: \.self) { jeu in

                                VStack (alignment: .leading, spacing: 6){
                                    
                                    Text(jeu)
                                        .font(.headline)
                                        .bold()
                                        .foregroundStyle(.darkwhite)

                                    ForEach(salonsParJeu[jeu] ?? [], id: \.salonID) { salon in
                                        
                                        SalonCardView(salon: salon)
                                            .padding(.bottom, 8)
                                        
                                    }
                                }
                            }
                        }
                        .padding()
                        .shadow(color: .darkpurple.opacity(0.8), radius: 8, x: 0, y: 6)
                    }

                    // Bouton de création
                    NavigationLink {
                        CreateSalonView()
                    } label: {
                        Image(systemName: "plus")
                            .font(.headline)
                            .foregroundStyle(.darkwhite)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.darkpurple)
                            .clipShape(Capsule())
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 10)
                }
            }
        }
        .task {
            addSalons(context: context)
        }
    }
}


//#Preview {
//    let schema = Schema([
//        Salon.self,
//        Game.self,
//        User.self
//    ])
//
//    let configuration = ModelConfiguration(
//        isStoredInMemoryOnly: true
//    )
//
//    let container = try! ModelContainer(
//        for: schema,
//        configurations: [configuration]
//    )
//
//    let minecraft = Game(
//        gameName: "Minecraft",
//        gamePlatforms: [.pc],
//        gameImage: "minecraft",
//        gameLogo: ",",
//        gameDescription: "Jeu de construction",
//        gameGenres: [.adventure],
//        gameReleaseYear: 2011,
//        gameStudio: "Mojang",
//        gameMood: [.chill],
//        gameMultiOrSolo: [.multi],
//        gameEstimatedTime: 60,
//        gameRating: 10
//    )
//
//    let lulu = User(
//        userMail: "lulu@mail.com",
//        userPseudo: "Lulubellule",
//        userPassword: "1234",
//        userAvatar: "avatar",
//        userIsConnected: true,
//        userGames: [],
//        userFriends: [],
//        userTitle: [.chill],
//        userEndorse: 12,
//        userBio: "Joueuse chill !"
//    )
//
//    let salonMinecraft = Salon(
//        salonName: "Soirée Minecraft",
//        salonLanguage: "Français",
//        salonMood: "Chill",
//        salonMaxPlayers: 2,
//        salonUsers: [lulu],
//        salonGame: minecraft
//    )
//
//    container.mainContext.insert(salonMinecraft)
//
//    return SocialView()
//        .modelContainer(container)
//}
//
