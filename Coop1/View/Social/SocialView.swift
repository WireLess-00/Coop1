
import SwiftUI
import SwiftData

struct SocialView: View {

    // Récupération des données SwiftData
    @Environment(\.modelContext) private var context
    @Query private var salons: [Salon]

    @State private var searchText = ""

    // Filtrer les salons selon la recherche par : nom de salon, nom du jeu
    var salonsFiltres: [Salon] {
        
        salons.filter { salon in
            
            searchText.isEmpty ||
            salon.salonName.localizedCaseInsensitiveContains(searchText) ||
            salon.salonGame.gameName.localizedCaseInsensitiveContains(searchText) ||
            salon.salonLanguage.localizedCaseInsensitiveContains(searchText)
            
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
                                    Text("Rechercher / Search ...")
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



#Preview {
    
    //nouvelle preview
    let schema = Schema([
        Salon.self,
        Game.self,
        User.self
    ])

    let configuration = ModelConfiguration(
        schema: schema,
        isStoredInMemoryOnly: true
    )

    let container = try! ModelContainer(
        for: schema,
        configurations: [configuration]
    )

    let context = container.mainContext

    let audrey = User(
        userMail: "audrey@mail.com",
        userPseudo: "audrey",
        userPassword: "1234",
        userAvatar: "",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.comp],
        userEndorse: 45,
        userBio: "miaou"
    )

    let lulu = User(
        userMail: "lulu@mail.com",
        userPseudo: "Lulubellule",
        userPassword: "1234",
        userAvatar: "",
        userIsConnected: false,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill !"
    )

    let ben = User(
        userMail: "ben@mail.com",
        userPseudo: "ben",
        userPassword: "1234",
        userAvatar: "",
        userIsConnected: false,
        userGames: [],
        userFriends: [],
        userTitle: [.comp],
        userEndorse: -5,
        userBio: "Hacker et cheater pro"
    )

    let minecraft = Game(
        gameName: "Minecraft",
        gamePlatforms: [.pc],
        gameImage: "",
        gameLogo: "",
        gameDescription: "Jeu de construction",
        gameGenres: [.adventure],
        gameReleaseYear: 2011,
        gameStudio: "Mojang",
        gameMood: [.chill],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 60,
        gameRating: 9.5
    )

    let stardew = Game(
        gameName: "Stardew Valley",
        gamePlatforms: [.pc],
        gameImage: "",
        gameLogo: "",
        gameDescription: "Simulation de ferme",
        gameGenres: [.cozy],
        gameReleaseYear: 2016,
        gameStudio: "ConcernedApe",
        gameMood: [.chill],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 60,
        gameRating: 9.0
    )

    let salon1 = Salon(
        salonName: "Soirée chill entre amis",
        salonLanguage: "Français",
        salonMood: "Chill",
        salonMaxPlayers: 5,
        salonUsers: [lulu, audrey],
        salonCreator: lulu,
        salonGame: minecraft
    )

    let salon2 = Salon(
        salonName: "Venez farmer avec nous !",
        salonLanguage: "Français",
        salonMood: "Chill",
        salonMaxPlayers: 4,
        salonUsers: [ben],
        salonCreator: ben,
        salonGame: stardew
    )

    context.insert(audrey)
    context.insert(lulu)
    context.insert(ben)

    context.insert(minecraft)
    context.insert(stardew)

    context.insert(salon1)
    context.insert(salon2)

    return SocialView()
        .modelContainer(container)
}
