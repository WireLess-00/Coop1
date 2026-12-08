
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

    // Création des données de démonstration
    func creerSalonsDemo() {

        if !salons.isEmpty {
            return
        }

        // Création des jeux
        let minecraft = Game(
            gameName: "Minecraft",
            gamePlatforms: [.ps5, .ps4, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8fu7.jpg",
            gameLogo: "",
            gameDescription: "Jeu de construction et d'aventure.",
            gameGenres: [.adventure],
            gameReleaseYear: 2011,
            gameStudio: "Mojang Studios",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 10
        )

        let overwatch = Game(
            gameName: "Overwatch 2",
            gamePlatforms: [.ps5, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6y2d.jpg",
            gameLogo: "",
            gameDescription: "Jeu de tir en équipe.",
            gameGenres: [.fps],
            gameReleaseYear: 2022,
            gameStudio: "Blizzard Entertainment",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 45,
            gameRating: 10
        )

        let stardew = Game(
            gameName: "Stardew Valley",
            gamePlatforms: [.ps4, .pc],
            gameImage: "",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6w51.jpg",
            gameDescription: "Simulation de vie à la ferme.",
            gameGenres: [.rpg, .adventure],
            gameReleaseYear: 2016,
            gameStudio: "ConcernedApe",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 10
        )

        // Insertion des jeux
        context.insert(minecraft)
        context.insert(overwatch)
        context.insert(stardew)

        // Création des salons
        let salon1 = Salon(
            salonName: "Vient papoter de nos crush :)",
            salonLanguage: "Français",
            salonMood: "Chill",
            salonMaxPlayers: 8,
            salonUsers: [marjorie],
            salonCreator: marjorie,
            salonGame: stardew
        )

        let salon2 = Salon(
            salonName: "Hardcore mode cause we are stronger",
            salonLanguage: "English",
            salonMood: "Défi",
            salonMaxPlayers: 2,
            salonUsers: [audrey],
            salonCreator: audrey,
            salonGame: minecraft
        )

        let salon3 = Salon(
            salonName: "Emeraude / Diams player",
            salonLanguage: "Français",
            salonMood: "Compétitif",
            salonMaxPlayers: 5,
            salonUsers: [lulu],
            salonCreator: lulu,
            salonGame: overwatch
        )
        
        let salon4 = Salon(
            salonName: "On cheat sur minecraft",
            salonLanguage: "Français",
            salonMood: "Incognito",
            salonMaxPlayers: 10,
            salonUsers: [ben],
            salonCreator: ben,
            salonGame: minecraft
        )

        // Insertion des salons
        context.insert(salon1)
        context.insert(salon2)
        context.insert(salon3)
        context.insert(salon4)

        do {
            try context.save()
            print("Jeux et salons enregistrés !")
        } catch {
            print("Erreur : \(error)")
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

                    // Test pour voir le nombre de salons trouvés
//                    Text("Salons trouvés : \(salonsFiltres.count)")
//                        .foregroundStyle(.white)

                    // Liste des salons regroupés par jeu
                    ScrollView {
                        VStack(spacing: 8) {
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
            creerSalonsDemo()
        }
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
