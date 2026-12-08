//
//  SocialDetailView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

//Struct pour associer un message à son utilisateur
struct SalonMessage: Identifiable {
    var id = UUID()
    var user: User
    var texte: String
}

struct SocialDetailView: View {
    
    //Récupère l'utilisateur connecté
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var utilisateursConnectes: [User]
    
    // Récupère le contexte SwiftData pour modifier le salon
    @Environment(\.modelContext) private var context
    
    //Récupérer donnée du salon sélectionné
    var salon: Salon
    
    @Query private var utilisateurs: [User]

    var joueursDuSalon: [User] {
        salon.salonUserIDs.compactMap { id in
            utilisateurs.first(where: { $0.userId == id })
        }
    }
    
    //Bouton personnalisé de retour vers le lobby pour qu'il s'affiche a sa gauche
    @Environment(\.dismiss) private var dismiss
    
    //Recupère les données de ce qu'on écrit en message
    @State private var messageText = ""
    
    //Liste des messages : vide au départ
    @State private var messages: [SalonMessage] = []
    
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
        
        ZStack {
            
            Color.bg
                .ignoresSafeArea()
            
            VStack {
                
                ScrollView {
                    
                    VStack (spacing: 12) {
                        
                        VStack (spacing: 8){
                            
                            HStack (spacing: 8){
                                
                                //bouton pour retourner vers la page salon différente de navstack
                                Button {

                                    dismiss()
                                    
                                } label: {
                                    
                                    Image(systemName: "chevron.left")
                                        .font(.title2)
                                        .foregroundStyle(.bg)
                                    
                                }
                                
                                //Coucou Lucie je t'ai justes mise ton image en mode Async car j'ai changer le DataGameimage en URL <3
                                //J'ai aussi mise dans ta préview L'URL Du Jeu
                                AsyncImage(url: salon.salonGame.gameLogo) { image in
                                    
                                    image
                                        .resizable()
                                        .scaledToFit()
                                    
                                } placeholder: {
                                    
                                    //Image temp le temps de l'affichage
                                    Image(systemName: "gamecontroller.fill")
                                        .foregroundStyle(.darkpurple)
                                    
                                }
                                .frame(width: 50, height: 50)
                                .padding(4)
                                
                                VStack (alignment: .leading, spacing: 4) {
                                    
                                    Text(salon.salonName)
                                        .font(.caption2)
                                        .bold()
                                        .foregroundStyle(.bg)
                                    
                                    HStack (spacing: 4){
                                        
                                        //Affichage de 3 avatars, préfix pose la limite d'affichage
                                        ForEach(joueursDuSalon.prefix(3), id: \.userId) { user in
                                            
                                            Group {
                                                
                                                if user.userAvatar.hasPrefix("http") {
                                                    
                                                    AsyncImage(url: URL(string: user.userAvatar)) { image in
                                                        image
                                                            .resizable()
                                                            .scaledToFill()
                                                        
                                                    } placeholder: {
                                                        
                                                        Image(systemName: "person.fill")
                                                            .resizable()
                                                            .scaledToFit()
                                                            .foregroundStyle(.darkpurple)
                                                        
                                                    }
                                                    
                                                } else {
                                                    
                                                    //Si l'avatar n'est pas une URL on affiche l'avatar enregistré en locale
                                                    Image(systemName: user.userAvatar.isEmpty ? "person.fill" : user.userAvatar)
                                                        .resizable()
                                                        .scaledToFit()
                                                        .foregroundStyle(.darkpurple)
                                                    
                                                }
                                                
                                            }//Fin de mon group
                                            .frame(width: 20, height: 20)
                                            .clipShape(Circle())
                                            .overlay(Circle().stroke(Color.darkpurple, lineWidth: 1))
                                            .shadow(color: .darkpurple, radius: 2, x: 2, y: 2)
                                            
                                        }//Fin de mon foreach
                                        
                                        //Vérifie si le salon contient plus de trois utilisateurs
                                        if joueursDuSalon.count > 3 {
                                            
                                            //Calcule le nombre d'utilisateurs présents non affichés
                                            Text("+\(joueursDuSalon.count - 3)")
                                                .font(.system(size: 10, weight: .bold))
                                                .foregroundStyle(.darkwhite)
                                                .frame(width: 20, height: 20)
                                                .background(Color.darkpurple)
                                                .clipShape(Circle())
                                                .overlay {Circle().stroke(Color.darkpurple, lineWidth: 1)}
                                                .shadow(color: .darkpurple, radius: 2, x: 2, y: 2)
                                            
                                        }
                                    }
                                    
                                }
                                
                                Spacer()
                                
                                VStack (alignment: .trailing, spacing: 8) {
                                    
                                    //Si le salon est ouvert, affiche ouvert / open sinon fermé / closed, isFrench permet de choisir la traduction
                                    Text(salon.isOpen ? (isFrench ? "Ouvert" : "Open") : (isFrench ? "Fermé" : "Closed"))
                                        .font(.caption2)
                                        .padding(.horizontal, 8)
                                        .background(salon.isOpen ? Color.green.opacity(0.25) : Color.red.opacity(0.25))
                                        .clipShape(Capsule())
                                    
                                    Text(salon.salonMood)
                                        .font(.caption)
                                        .foregroundStyle(.darkpurple)
                                        .padding(.trailing, 8)
                                    
                                }
                                
                                Menu {
                                    
                                    //Bouton poubelle : quitte définitivement le salon
                                    Button (role: .destructive) {
                                        
                                        if let utilisateur = utilisateursConnectes.first {
                                            
                                            leaveSalon(
                                                salon: salon,
                                                utilisateur: utilisateur,
                                                context: context
                                            )
                                            
                                            dismiss()
                                            
                                        }
                                        
                                    } label: {
                                        
                                        Label(isFrench ? "Quitter le salon" : "Leave the room", systemImage: "trash")
                                        
                                    }
                                } label: {
                                    
                                        Image(systemName: "ellipsis")
                                            .font(.title3)
                                            .foregroundStyle(.darkpurple)
                                            .padding(6)
                                        
                                    }
                                
                            }
                            
                        }//Fin de mon entete
                        
                    }//Fin de ma vstack
                    .padding(6)
                    .background(Color.darkwhite)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .shadow(color: .darkpurple, radius: 8, y: 5)
                    
                    //Message auto quand on rejoint
                    VStack (spacing: 4) {
                        
                        //Choisit le texte en fonction de la langue du salon
                        Text(isFrench ? "Salon rejoint" : "Room Joinded")
                            .font(.caption)
                            .foregroundStyle(.green)
                        
                        Text(isFrench ? "Vous avez rejoint ce salon !" : "You have joined this room !")
                            .font(.caption2)
                            .foregroundStyle(.darkwhite)
                        
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    
                    //Bloc de bienvenue + lien discord (pour le moment renvoie sur la page principale de discord)
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text(isFrench ? "🎮 Bienvenue dans le salon ! Vous avez rejoint le salon \"\(salon.salonName)\". Présentez-vous et organisez votre partie avec les autres joueurs !" : "🎮  Welcome to the room ! You have joined \"\(salon.salonName)\". Introduce yourself and get ready to play with the other players ! ")
                            .font(.caption)
                            .foregroundStyle(.bg)
                        
                        //Séparateur visuel
                        Divider()
                            .overlay(Color.darkpurple)
                        
                        HStack {
                            
                            Image(systemName: "bubble.left")
                                .font(.caption)
                            
                            Text(isFrench ? "Vous pouvez rejoindre le vocal Discord" : "You can join the Discord voice chat")
                        }
                        .foregroundStyle(.bg)
                        .font(.caption)
                        
                        //Lien externe vers le didi
                        Link(destination: URL(string: "https://discord.com")!) {
                            
                            HStack {
                                
                                Text(isFrench ? "Ouvrir Discord" : "Open Discord")
                                
                                Image(systemName: "link")
                                
                            }
                            .font(.caption)
                            .foregroundStyle(.darkwhite)
                            .frame(maxWidth: .infinity)
                            .padding(8)
                            .background(Color.darkpurple)
                            .clipShape(Capsule())
                            
                        }
                        
                    }
                    .padding()
                    .background(Color.darkwhite)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .shadow(color: .darkpurple, radius: 8, y: 5)
                    
                    //Bloc de disuccion
                    VStack(alignment: .leading, spacing: 8) {
                        
                        ForEach(messages) { message in
                            
                            //Compare l'identifiant de l'auteur du message avec celui de l'utilisateur connecté dans le salon, si c'est identique c'est aligné a droite sinon aligné à gauche
                            VStack(alignment: message.user.userId == joueursDuSalon.first(where: { $0.userIsConnected })?.userId ? .trailing : .leading, spacing: 4) {
                                
                                //Affiche le pseudo de la personne qui parle en maj
                                Text(message.user.userPseudo.uppercased())
                                    .font(.caption)
                                    .foregroundStyle(.darkwhite)
                                
                                //Contenu du message
                                Text(message.texte)
                                    .foregroundStyle(.bg)
                                    .padding(12)
                                    .background(Color.darkwhite)
                                    .clipShape(RoundedRectangle(cornerRadius: 24))
                                    .shadow(color: .darkpurple, radius: 8, y: 5)
                                
                            }
                            .frame(maxWidth: .infinity, alignment: message.user.userId == joueursDuSalon.first(where: { $0.userIsConnected })?.userId ? .trailing : .leading)
                            //Aligne les bulles en fonction de qui parle
                            
                        }
                        
                    }
                    .padding()
                    
                }//Fin de ma scrollview
                .toolbar(.hidden, for: .navigationBar)
                //cacher le retour auto fait avec la navstack
                
                //Barre de saisie
                HStack {
                    
                    TextField("", text: $messageText, prompt: Text(isFrench ? "Écrire un message..." : "Write a message...").foregroundColor(.bg.opacity(0.6)))
                        .padding(12)
                        .foregroundStyle(.bg)
                        .background(Color.darkwhite)
                        .clipShape(RoundedRectangle(cornerRadius: 24))
                        .tint(.darkpurple)
                    
                    Button {
                        
                        //Supprime les espaces et retours à la ligne inutiles
                        let texte = messageText.trimmingCharacters(in: .whitespacesAndNewlines)
                        
                        //On cherche l'user connecté dans le salon et on vérifie que le message n'est pas vide
                        if let utilisateurConnecte = utilisateursConnectes.first,
                           joueursDuSalon.contains(where: { $0.userId == utilisateurConnecte.userId }),
                           !texte.isEmpty {
                            
                            //Ajouter son message et on associe le texte à l'utilisateur qui vient de l'envoyer
                            messages.append(SalonMessage(user: utilisateurConnecte, texte: texte))
                            
                            //On vide le champ de saisie après l'envoi
                            messageText = ""
                            
                            //Faire parler les autres utilisateurs (bon c'est pas connecté à ce qu'ils écrivent c'est du brut mais pour cet effet d'échange)
                            for autreMembre in joueursDuSalon where autreMembre.userId != utilisateurConnecte.userId {

                                var reponse = ""

                                if autreMembre.userPseudo == "audrey" {

                                    let reponsesFR = [
                                        "Coucou tout le monde !",
                                        "Trop bien, je suis partante !",
                                        "On commence quand ?",
                                        "J'arrive !",
                                        "Ça promet !"
                                    ]

                                    let reponsesEN = [
                                        "Hey everyone!",
                                        "Sounds great, I'm in!",
                                        "When do we start?",
                                        "I'm coming!",
                                        "This is going to be fun!"
                                    ]

                                    reponse = (isFrench ? reponsesFR : reponsesEN).randomElement()!

                                } else if autreMembre.userPseudo == "marjorie" {

                                    let reponsesFR = [
                                        "On se donne des personnages à jouer ?",
                                        "Ça me tente bien !",
                                        "Je suis disponible !"
                                    ]

                                    let reponsesEN = [
                                        "Should we choose characters?",
                                        "Sounds fun!",
                                        "I'm available!"
                                    ]

                                    reponse = (isFrench ? reponsesFR : reponsesEN).randomElement()!

                                } else if autreMembre.userPseudo == "ben" {

                                    let reponsesFR = [
                                        "J'arrive !",
                                        "Attendez-moi !",
                                        "C'est parti !"
                                    ]

                                    let reponsesEN = [
                                        "I'm coming!",
                                        "Wait for me!",
                                        "Let's go!"
                                    ]

                                    reponse = (isFrench ? reponsesFR : reponsesEN).randomElement()!
                                }

                                //Vérifie qu'une réponse a bien été trouvée
                                if !reponse.isEmpty {
                                    
                                    //Ajoute la réponse au tableau des messages et associe le message au membre qui vient de répondre
                                    messages.append(SalonMessage(user: autreMembre, texte: reponse))
                                    
                                }
                            }
                        }
                        
                    } label: {
                        
                        Image(systemName: "paperplane.fill")
                            .foregroundStyle(.darkpurple)
                            .padding(12)
                            .background(Color.darkwhite)
                            .clipShape(Circle())
                        
                    }
                }
                .padding(8)
                
            }
            
        }//Fin de ma zstack
        .task {
            guard let utilisateur = utilisateursConnectes.first else {
                return
            }

            joinSalon(
                salon: salon,
                utilisateur: utilisateur,
                context: context
            )
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for: User.self, Game.self, Salon.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )

    let jeuTest = Game(
        gameName: "Minecraft",
        gamePlatforms: [.pc],
        gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8fu7.jpg",
        gameLogo: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png",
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
        userPseudo: "audrey",
        userPassword: "1234",
        userAvatar: "person.fill",
        userIsConnected: false,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill !"
    )

    let marjorie = User(
        userMail: "marjorie@mail.com",
        userPseudo: "marjorie",
        userPassword: "1234",
        userAvatar: "person.fill",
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
        userAvatar: "person.fill",
        userIsConnected: false,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueur chill !"
    )

    let salonTest = Salon(
        salonName: "Soirée Minecraft",
        salonLanguage: "français",
        salonMood: "Chill",
        salonMaxPlayers: 5,
        salonUsers: [lulu, audrey, marjorie, ben],
        salonCreator: lulu,
        salonGame: jeuTest
    )

    container.mainContext.insert(jeuTest)
    container.mainContext.insert(lulu)
    container.mainContext.insert(audrey)
    container.mainContext.insert(marjorie)
    container.mainContext.insert(ben)
    container.mainContext.insert(salonTest)

    return SocialDetailView(salon: salonTest)
        .modelContainer(container)
}
