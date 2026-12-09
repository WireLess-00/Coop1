//
//  HistoryView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct HistoryView: View {
    
    //Récup les salons enregistrés
    @Query private var salons: [Salon]
    
    //Récup l'utilisateur connecté
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var utilisateursConnectes: [User]
    
    //Récup les utilisateurs pour pouvoir retrouver les profils à partir de leurs identifiants UUID
    @Query private var utilisateurs: [User]
    
    //Vérifier la langue du salon
    func isFrench(_ salon: Salon) -> Bool {
        
        //On recup la langue du salon sélectionné
        let langue = salon.salonLanguage
            .trimmingCharacters(in: .whitespacesAndNewlines) //Supprime les espaces inutiles
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "fr_FR")) //Ignore les acccents et les différences entre maj et min
        
        return langue == "francais"
        //Renvoie true si c'est français
    }
    
    //Récup les salons auxquels l'utilisateur a participé
    var salonsHistorique: [Salon] {
        
        guard let utilisateur = utilisateursConnectes.first
        else {
            return []
        }
        return salons.filter { salon in
        
            salon.salonUserIDs.contains(utilisateur.userId)
            
        }
    }
    
    var historiquesParJeu: [String: [Salon]] {
        
        Dictionary(grouping: salonsHistorique) {
            $0.salonGame.gameName
        }
    }
    
    var body: some View {
        
        ZStack {
            
            Color.bg
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 12) {
                
                Text("Historique")
                    .font(.headline)
                    .bold()
                    .foregroundStyle(.darkwhite)
                    .padding(.horizontal)
                
                if salonsHistorique.isEmpty {
                    
                    Spacer()
                    
                    HStack(spacing: 12) {
                        
                        Image(systemName: "clock.arrow.circlepath")
                            .font(.system(size: 30))
                            .foregroundStyle(.darkwhite)
                        
                        Text("Aucun historique pour le moment.")
                            .foregroundStyle(.darkwhite)
                            .font(.subheadline)
                    }
                    .frame(maxWidth: .infinity)
                    
                    Spacer()
                    
                }//Fin de ma condition if mon historique est vide
                else {
                    
                    ScrollView {
                        
                        VStack (alignment: .leading, spacing: 12) {
                            
                            //salonID sert d'identifiant unique pour différencier les cartes
                            ForEach(historiquesParJeu.keys.sorted(), id: \.self) { nomJeu in
                            
                                VStack (alignment: .leading, spacing: 12) {
                                    
                                    HStack {
                                        
                                        Text(nomJeu)
                                            .font(.headline)
                                            .foregroundStyle(.darkwhite)
                                        
                                        Spacer()
                                        
                                        Text("\(historiquesParJeu[nomJeu]?.count ?? 0) salons")
                                            .font(.caption)
                                            .foregroundStyle(.darkwhite.opacity(0.7))
                                    }
                                    .padding(.horizontal, 4)
                                    
                                    ForEach(historiquesParJeu[nomJeu] ?? [], id: \.salonID) { salon in
                                        
                                        NavigationLink {
                                            
                                            SocialDetailView(salon: salon)
                                            
                                        } label: {
                                            
                                            VStack (alignment: .leading, spacing: 12){
                                                
                                                HStack (spacing: 12) {
                                                    
                                                    AsyncImage(url: salon.salonGame.gameLogo) { image in
                                                        
                                                        image
                                                            .resizable()
                                                            .scaledToFit()
                                                        
                                                    } placeholder: {
                                                        
                                                        Image(systemName: "gamecontroller.fill")
                                                            .foregroundStyle(.darkpurple)
                                                        
                                                    }
                                                    .frame(width: 50, height: 50)
                                                    
                                                    VStack (alignment: .leading, spacing: 4) {
                                                        
                                                        Text(salon.salonGame.gameName)
                                                            .font(.headline)
                                                            .foregroundStyle(.bg)
                                                        
                                                        Text(salon.salonName)
                                                            .font(.caption)
                                                            .foregroundStyle(.bg.opacity(0.7))
                                                        
                                                    }
                                                    
                                                    Spacer()
                                                    
                                                }
                                                
                                                Divider()
                                                    .overlay(Color.darkpurple)
                                                
                                                
                                                //Afficher les joueurs du salon
                                                Text(isFrench(salon) ? "Vous avez joué avec:" : "You played with:")
                                                    .font(.subheadline)
                                                    .bold()
                                                    .foregroundStyle(.bg)
                                                
                                                //Récup les autres participants du salon
                                                let autresJoueurs = salon.salonUserIDs
                                                    .filter { $0 != utilisateursConnectes.first?.userId } //exclusion de l'user connecté
                                                    .compactMap { id in
                                                        utilisateurs.first(where: { $0.userId == id }) //transforme chaque UUID en utilisateur, en recherchant son profil dans swiftData
                                                    }
                                                
                                                //Si personne n'a été trouvé
                                                if autresJoueurs.isEmpty {
                                                    
                                                    Text(isFrench(salon) ? "Vous étiez seul(e) dans ce salon." : "You were alone in this room.")
                                                        .font(.caption)
                                                        .foregroundStyle(.bg)
                                                    
                                                } else {
                                                    
                                                    ForEach (autresJoueurs, id: \.userId) { joueur in
                                                        
                                                        NavigationLink {
                                                            
                                                            FriendProfileView(friend: joueur)
                                                            
                                                        } label: {
                                                            
                                                            HStack (spacing: 12) {
                                                                
                                                                if joueur.userAvatar.hasPrefix("http"),
                                                                   let url = URL(string: joueur.userAvatar) {
                                                                    
                                                                    AsyncImage(url: url) { image in
                                                                        image
                                                                            .resizable()
                                                                            .scaledToFill()
                                                                            .frame(width: 25, height: 25)
                                                                            .clipShape(Circle())
                                                                        
                                                                    } placeholder: {
                                                                        
                                                                        Image(systemName: "person.fill")
                                                                            .foregroundStyle(.darkpurple)
                                                                            .frame(width: 25, height: 25)
                                                                            .clipShape(Circle())
                                                                        
                                                                    }
                                                                    
                                                                } else {
                                                                    
                                                                    Image(systemName: joueur.userAvatar.isEmpty ? "person.fill" : joueur.userAvatar)
                                                                        .resizable()
                                                                        .scaledToFill()
                                                                        .foregroundStyle(.darkpurple)
                                                                        .frame(width: 25, height: 25)
                                                                        .clipShape(Circle())
                                                                    
                                                                    
                                                                }
                                                                
                                                                Text(joueur.userPseudo)
                                                                    .font(.subheadline)
                                                                    .foregroundStyle(.bg)
                                                                
                                                                Spacer()
                                                                
                                                                Image(systemName: "chevron.right")
                                                                    .font(.subheadline)
                                                                    .foregroundStyle(.darkpurple.opacity(0.7))
                                                                
                                                            }
                                                            .contentShape(Rectangle())
                                                        }
                                                        .buttonStyle(.plain)
                                                    }
                                                    
                                                }
                                                
                                            }
                                            .padding()
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(Color.darkwhite)
                                            .clipShape(RoundedRectangle(cornerRadius: 24))
                                            .shadow(color: .darkpurple, radius: 2, y: 4)
                                        }
                                    }
                                }
                            }
                            
                        }//Fin de ma vstack
                        .padding(12)
                        
                    }//Fin de ma scrollview
                    
                }//Fin de ma condition else
                
            }//Fin de ma vstack principale
            
            
        }//Fin de ma zstack principale
        
    }
    
}


#Preview {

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

    let lulu = User(
        userMail: "lulu@mail.com",
        userPseudo: "Lulubellule",
        userPassword: "1234",
        userAvatar: "person.fill",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill !"
    )

    let audrey = User(
        userMail: "audrey@mail.com",
        userPseudo: "Audrey",
        userPassword: "1234",
        userAvatar: "person.fill",
        userIsConnected: false,
        userGames: [],
        userFriends: [],
        userTitle: [.comp],
        userEndorse: 45,
        userBio: "miaou"
    )

    let marjorie = User(
        userMail: "marjorie@mail.com",
        userPseudo: "Marjorie",
        userPassword: "1234",
        userAvatar: "person.fill",
        userIsConnected: false,
        userGames: [],
        userFriends: [],
        userTitle: [.mentor],
        userEndorse: 89,
        userBio: "meow"
    )

    let ben = User(
        userMail: "ben@mail.com",
        userPseudo: "Ben",
        userPassword: "1234",
        userAvatar: "person.fill",
        userIsConnected: false,
        userGames: [],
        userFriends: [],
        userTitle: [.comp],
        userEndorse: -5,
        userBio: "Gamer"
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
        salonUsers: [lulu, audrey, marjorie],
        salonCreator: audrey,
        salonGame: minecraft
    )

    let salon2 = Salon(
        salonName: "Let's farm together!",
        salonLanguage: "Anglais",
        salonMood: "Chill",
        salonMaxPlayers: 4,
        salonUsers: [lulu, ben],
        salonCreator: ben,
        salonGame: stardew
    )

    context.insert(lulu)
    context.insert(audrey)
    context.insert(marjorie)
    context.insert(ben)

    context.insert(minecraft)
    context.insert(stardew)

    context.insert(salon1)
    context.insert(salon2)

    return HistoryView()
        .modelContainer(container)
}

