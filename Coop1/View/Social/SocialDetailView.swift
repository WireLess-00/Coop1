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
    
    // Afficher la pop-up d'endorsement
    @State private var showEndorsement = false
    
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
                                            .shadow(color: .darkpurple, radius: 2, y: 4)
                                            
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
                                                .shadow(color: .darkpurple, radius: 2, y: 4)
                                            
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
                                
                            }
                            
                        }//Fin de mon entete
                        
                    }//Fin de ma vstack
                    .padding(6)
                    .background(Color.darkwhite)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .shadow(color: .darkpurple, radius: 2, y: 4)
                    
                    ZStack {
                        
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
                        .multilineTextAlignment(.center)
                        .padding(.vertical, 8)
                        
                        HStack {
                            
                            Spacer()
                            
                            Menu {
                                
                                //Bouton poubelle : quitte définitivement le salon
                                Button (role: .destructive) {
                                    
                                    //Affiche la pop up
                                    showEndorsement = true
                                    
                                } label: {
                                    
                                    Label(isFrench ? "Quitter le salon" : "Leave the room", systemImage: "trash")
                                        .tint(.red)
                                    
                                }
                                
                            } label: {
                                
                                Image(systemName: "trash")
                                    .font(.subheadline)
                                    .padding(4)
                                    .foregroundStyle(.red)
                                
                            }
                            .tint(.red)
                        }
                        
                    }
                    .frame(maxWidth: .infinity)
                    .padding(4)
                    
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
                    .shadow(color: .darkpurple, radius: 2, y: 4)
                    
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
                                    .shadow(color: .darkpurple, radius: 2, y: 4)
                                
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
                                
                                let reponsesFR: [String]
                                let reponsesEN: [String]
                                
                                switch autreMembre.userPseudo.lowercased() {

                                    case "audrey":
                                        reponsesFR = [
                                            "Coucou tout le monde ! 🦋",
                                            "Trop bien, je suis partante !",
                                            "On commence quand ?",
                                            "J'arrive avec mes petites ailes !",
                                            "Ça promet une super soirée !",
                                            "Hâte de jouer avec vous !",
                                            "Quelqu'un veut faire équipe avec moi ?"
                                        ]

                                        reponsesEN = [
                                            "Hey everyone! 🦋",
                                            "Sounds great, I'm in!",
                                            "When do we start?",
                                            "I'm coming!",
                                            "This is going to be a great evening!",
                                            "Can't wait to play with you!",
                                            "Anyone want to team up with me?"
                                        ]

                                    case "marjorie":
                                        reponsesFR = [
                                            "On se donne des personnages à jouer ?",
                                            "Ça me tente bien !",
                                            "Je suis disponible !",
                                            "Vous avez besoin d'un petit conseil ?",
                                            "Je peux vous aider si besoin !",
                                            "On devrait préparer une petite stratégie.",
                                            "Pas de panique, on va gérer ça !"
                                        ]

                                        reponsesEN = [
                                            "Should we choose characters?",
                                            "Sounds fun!",
                                            "I'm available!",
                                            "Need a little advice?",
                                            "I can help if needed!",
                                            "We should prepare a strategy.",
                                            "Don't worry, we'll handle it!"
                                        ]

                                    case "ben":
                                        reponsesFR = [
                                            "J'arrive !",
                                            "Attendez-moi !",
                                            "C'est parti !",
                                            "Je suis chaud pour cette partie !",
                                            "On va tout casser !",
                                            "Qui lance la partie ?",
                                            "Prêts à gagner ?"
                                        ]

                                        reponsesEN = [
                                            "I'm coming!",
                                            "Wait for me!",
                                            "Let's go!",
                                            "I'm ready for this game!",
                                            "Let's crush it!",
                                            "Who's starting the game?",
                                            "Ready to win?"
                                        ]

                                    case "yves":
                                        reponsesFR = [
                                            "On devrait rester groupés pour cette partie !",
                                            "Je suis toujours partant pour jouer en équipe !",
                                            "On va relever ce défi ensemble !",
                                            "Quelqu'un a une stratégie en tête ?",
                                            "Je peux prendre un rôle de soutien si besoin.",
                                            "Le travail d'équipe, c'est la clé !",
                                            "Allez, on se motive !"
                                        ]

                                        reponsesEN = [
                                            "We should stick together this game!",
                                            "I'm always up for team play!",
                                            "Let's take on this challenge together!",
                                            "Anyone got a strategy in mind?",
                                            "I can take a support role if needed.",
                                            "Teamwork is the key!",
                                            "Come on, let's get motivated!"
                                        ]

                                    case "maiwenn":
                                        reponsesFR = [
                                            "Coucou ! Ça va être sympa ici ! 🌸",
                                            "Je suis partante pour une petite session chill.",
                                            "On joue tranquillement, sans pression !",
                                            "J'espère qu'on va bien rigoler !",
                                            "Je prépare mon petit setup !",
                                            "Trop contente de vous retrouver !",
                                            "On prend notre temps, pas de stress !"
                                        ]

                                        reponsesEN = [
                                            "Hey! This is going to be fun! 🌸",
                                            "I'm up for a chill gaming session.",
                                            "Let's play without any pressure!",
                                            "Hope we'll have a good laugh!",
                                            "Getting my setup ready!",
                                            "So happy to see you all!",
                                            "No rush, no stress!"
                                        ]

                                    case "claudine":
                                        reponsesFR = [
                                            "Bienvenue à tous ! 😊",
                                            "N'hésitez pas si vous avez besoin d'aide !",
                                            "Je peux vous partager quelques astuces.",
                                            "On va prendre le temps de bien s'organiser.",
                                            "Quelqu'un découvre le jeu ?",
                                            "Je connais quelques petites techniques utiles !",
                                            "Le principal, c'est de s'amuser ensemble."
                                        ]

                                        reponsesEN = [
                                            "Welcome everyone! 😊",
                                            "Let me know if you need any help!",
                                            "I can share a few tips.",
                                            "Let's take some time to get organized.",
                                            "Is anyone new to the game?",
                                            "I know a few useful tricks!",
                                            "The main thing is to have fun together."
                                        ]

                                    case "aleesha":
                                        reponsesFR = [
                                            "Coucou ! Trop contente d'être là ! 💜",
                                            "Moi, je suis là pour m'amuser !",
                                            "Ça va être une bonne soirée !",
                                            "On lance une petite partie ?",
                                            "Je sens qu'on va bien rigoler !",
                                            "Peu importe le résultat, amusons-nous !",
                                            "Quelqu'un veut jouer avec moi ?"
                                        ]

                                        reponsesEN = [
                                            "Hey! So happy to be here! 💜",
                                            "I'm just here to have fun!",
                                            "It's going to be a great evening!",
                                            "Shall we start a game?",
                                            "I feel like we're going to have fun!",
                                            "Whatever the result, let's enjoy ourselves!",
                                            "Anyone want to play with me?"
                                        ]

                                    case "aya":
                                        reponsesFR = [
                                            "Bon, on est là pour gagner ! 🔥",
                                            "Je ne compte pas perdre aujourd'hui !",
                                            "On se concentre et on donne tout !",
                                            "Qui est prêt pour un défi ?",
                                            "J'espère que vous êtes entraînés !",
                                            "Allez, on passe à l'action !",
                                            "Je veux voir du niveau !"
                                        ]

                                        reponsesEN = [
                                            "Alright, we're here to win! 🔥",
                                            "I'm not planning to lose today!",
                                            "Let's focus and give it our all!",
                                            "Who's ready for a challenge?",
                                            "Hope you've been practicing!",
                                            "Come on, let's get moving!",
                                            "I want to see some skills!"
                                        ]

                                    case "litan":
                                        reponsesFR = [
                                            "Moi ça me va !",
                                            "On verra bien ce que ça donne.",
                                            "Je suis là, tranquille.",
                                            "Pas besoin de trop réfléchir, on lance !",
                                            "Ça marche pour moi.",
                                            "Je vais jouer à ma façon comme d'habitude.",
                                            "Allez, pourquoi pas !"
                                        ]

                                        reponsesEN = [
                                            "Works for me!",
                                            "Let's see how it goes.",
                                            "I'm here, just chilling.",
                                            "No need to overthink it, let's play!",
                                            "Sounds good to me.",
                                            "I'll play my own way as usual.",
                                            "Sure, why not!"
                                        ]

                                    case "josé":
                                        reponsesFR = [
                                            "Ravi de faire une partie avec vous !",
                                            "J'adore rencontrer de nouveaux joueurs !",
                                            "Vous jouez souvent ensemble ?",
                                            "Quelqu'un veut me faire découvrir une nouvelle technique ?",
                                            "Je suis curieux de voir comment vous jouez !",
                                            "Ça fait plaisir de rencontrer de nouvelles personnes.",
                                            "Alors, qu'est-ce qu'on joue ?"
                                        ]

                                        reponsesEN = [
                                            "Happy to play with you all!",
                                            "I love meeting new players!",
                                            "Do you often play together?",
                                            "Anyone want to show me a new technique?",
                                            "I'm curious to see how you play!",
                                            "It's nice meeting new people.",
                                            "So, what are we playing?"
                                        ]

                                    case "alex":
                                        reponsesFR = [
                                            "Je suis posé, prêt à jouer !",
                                            "On peut discuter pendant la partie aussi.",
                                            "Ça fait plaisir de retrouver du monde !",
                                            "Une petite session tranquille, ça fait du bien.",
                                            "Je suis disponible si quelqu'un veut faire équipe.",
                                            "On lance quand vous voulez !",
                                            "Vous avez passé une bonne journée ?"
                                        ]

                                        reponsesEN = [
                                            "I'm chilling and ready to play!",
                                            "We can chat while playing too.",
                                            "Nice to see everyone again!",
                                            "A relaxing gaming session sounds great.",
                                            "I'm available if anyone wants to team up.",
                                            "I'm ready whenever you are!",
                                            "Did you all have a good day?"
                                        ]

                                    default:
                                        // Pour les utilisateurs qui n'ont pas encore de réponses personnalisées
                                        reponsesFR = [
                                            "Je suis partant !",
                                            "Ça marche pour moi !",
                                            "On commence quand ?",
                                            "Bien joué !",
                                            "Quelqu'un veut faire équipe ?"
                                        ]

                                        reponsesEN = [
                                            "I'm in!",
                                            "Sounds good to me!",
                                            "When do we start?",
                                            "Well played!",
                                            "Anyone want to team up?"
                                        ]
                                    }

                                //Choisir une réponse selon la langue
                                reponse = (isFrench ? reponsesFR : reponsesEN).randomElement() ?? ""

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
        .sheet(isPresented: $showEndorsement, onDismiss: {
            
            //Quand la pop up se ferme, on quitte le salon
            if let utilisateur = utilisateursConnectes.first {
                
                leaveSalon(salon: salon, utilisateur: utilisateur, context: context)
                
                dismiss()
                
            }
            
        }) {
            
            EndorsementView(
                    joueurs: joueursDuSalon.filter {
                        $0.userId != utilisateursConnectes.first?.userId
                    },
                    isFrench: isFrench,
                    onEndorse: { utilisateur in

                        // Ajouter 1 endorsement au joueur sélectionné
                        utilisateur.userEndorse += 1

                        // Sauvegarder dans SwiftData
                        try? context.save()
                    }
                )
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
            
        }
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
