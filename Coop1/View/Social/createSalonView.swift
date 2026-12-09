//
//  createSalonView.swift
//  Coop1
//
//  Created by Apprenant 29 on 04/12/2026.
//

import SwiftUI
import SwiftData

struct CreateSalonView: View {
    
    @Environment(\.modelContext) private var context
    
    //Pour renvoyer directement vers la page socialView et pas la page de formulaire
    @Environment(\.dismiss) private var dismiss
    
    @Query private var jeux: [Game]
    
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var utilisateursConnectes: [User]
    
    //Info du formulaire
    @State private var salonName = ""
    @State private var salonLanguage = "Français"
    @State private var salonMood = "Chill"
    @State private var salonMaxPlayers = 1
    
    @State private var jeuSelectionne: Game?
    
    //Nav vers le chat
    @State private var salonCree: Salon?
    
    //Liste de choix - pour éviter les bétises
    private let langues = ["Français", "Anglais/English", "Chinois/Chinese", "Allemand/Deutsch", "Espagnol/Spanish"]
    
    var isFrench: Bool {
        salonLanguage == "Français"
    }
    
    private let ambiances = [
        "Chill",
        "Compétitif",
        "Speedrun",
        "Fun",
        "Just Talking"
    ]
    
    var body: some View {
        
        ZStack {
            
            Color.bg
                .ignoresSafeArea()
            
            ScrollView {
                
                VStack (alignment: .leading, spacing: 16) {
                    
                    VStack (spacing: 8) {
                    
                        Image(systemName: "gamecontroller.fill")
                            .font(.system(size: 32))
                            .foregroundStyle(.darkpurple)
                            .padding(12)
                            .background(Color.darkwhite)
                            .clipShape(Circle())
                        
                        Text(isFrench ? "Créer un salon" : "Create a room")
                            .font(.headline)
                            .foregroundStyle(.darkwhite)
                        
                        Text(isFrench ? "Personnalise ton salon et trouve des joueurs!" : "Customize your room and find players!")
                            .font(.subheadline)
                            .foregroundStyle(.darkwhite.opacity(0.8))
                            .multilineTextAlignment(.center)
                        
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)
                    
                    //Language
                    VStack (alignment: .leading, spacing: 12) {
                        
                        Label(isFrench ? "Langue du salon" : "Room language", systemImage: "globe")
                            .font(.subheadline)
                            .foregroundStyle(.darkwhite)
                        
                        Menu {
                            
                            ForEach(langues, id: \.self) { langue in
                                
                                Button {
                                    
                                    salonLanguage = langue
                                    
                                } label: {
                                    
                                    if salonLanguage == langue { Label(langue, systemImage: "checkmark")}
                                    else { Text(langue )}
                                    
                                }
                                
                            }
                            
                        } label: {
                            
                            HStack {
                                
                                Text(salonLanguage)
                                    .foregroundStyle(.bg)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.down")
                                    .foregroundStyle(.darkpurple)
                                
                            }
                            .padding()
                            .background(Color.darkwhite)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(color: .darkpurple, radius: 2, y: 4)
                            
                        }
                        
                    }
                    .padding()
                    .background(Color.darkwhite.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    //Name
                    VStack (alignment: .leading, spacing: 12) {
                        
                        Label(isFrench ? "Nom du salon" : "Room name", systemImage: "text.alignleft")
                            .font(.subheadline)
                            .foregroundStyle(.darkwhite)
                        
                        TextField(isFrench ? "Ex: Partie chill entre amis" : "Ex: Chill night with the boys", text: $salonName)
                            .padding()
                            .background(Color.darkwhite)
                            .foregroundStyle(.bg)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(color: .darkpurple, radius: 2, y: 4)
                        
                    }
                    .padding()
                    .background(Color.darkwhite.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    //Game
                    VStack (alignment: .leading, spacing: 12) {
                        
                        Label(isFrench ? "Choisir un jeu" : "Choose a game", systemImage: "gamecontroller")
                            .font(.subheadline)
                            .foregroundStyle(.darkwhite)
                        
                        Menu {
                            
                            ForEach(jeux, id: \.persistentModelID) {jeu in
                            
                                Button {
                                    jeuSelectionne = jeu
                                } label: {
                                    Text(jeu.gameName)
                                }
                            
                            }
                            
                        } label: {
                            
                            HStack {
                                
                                Text(jeuSelectionne?.gameName ?? (isFrench ? "Sélectionner un jeu" : "Select a game"))
                                    .foregroundStyle(.bg)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.down")
                                    .foregroundStyle(.darkpurple)
                                
                            }
                            .padding()
                            .background(Color.darkwhite)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(color: .darkpurple, radius: 2, y: 4)
                            
                        }
                        
                    }
                    .padding()
                    .background(Color.darkwhite.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    //Mood
                    VStack (alignment: .leading, spacing: 12) {
                        
                        Label(isFrench ? "Ambiance" : "Mood", systemImage: "sparkles")
                            .font(.subheadline)
                            .foregroundStyle(.darkwhite)
                        
                        Picker(isFrench ? "Ambiance" : "Mood", selection: $salonMood) {
                            
                            ForEach(ambiances, id: \.self) { ambiance in
                                
                                Text(ambiance == "Compétitif" ? (isFrench ? "Compétitif" : "Competitive") : ambiance == "Just talking" ? (isFrench ? "Discussion" : "Just talking") : ambiance)
                                        .tag(ambiance)
                            
                            }
                            
                        }
                        .tint(.bg)
                        .padding(.horizontal)
                        .background(Color.darkwhite)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .shadow(color: .darkpurple, radius: 2, y: 4)
                        
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.darkwhite.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    //NB players
                    VStack (alignment: .leading, spacing: 12) {
                        
                        Label(isFrench ? "Nombre de joueurs" : "Number of players invited", systemImage: "person.2.fill")
                            .font(.subheadline)
                            .foregroundStyle(.darkwhite)
                        
                        HStack {
                            
                            HStack (spacing: 4) {
                                
                                Text("\(salonMaxPlayers)")
                                    .font(.subheadline)
                                    .foregroundStyle(.darkwhite)
                                
                                Text(isFrench ? "Joueurs" : "Maximum players")
                                    .font(.caption2)
                                    .foregroundStyle(.darkwhite.opacity(0.7))
                                
                            }
                            
                            Spacer()
                            
                            Button {
                                
                                if salonMaxPlayers > 2 {
                                    salonMaxPlayers -= 1
                                }
                                
                            } label: {
                                
                                Image(systemName: "minus")
                                    .foregroundStyle(.darkwhite)
                                    .frame(width: 32, height: 32)
                                    .background(Color.darkpurple)
                                    .clipShape(Circle())
                                
                            }
                            
                            Button {
                                
                                if salonMaxPlayers < 20 {
                                    salonMaxPlayers += 1
                                }
                                
                            } label: {
                                
                                Image(systemName: "plus")
                                    .foregroundStyle(.darkwhite)
                                    .frame(width: 32, height: 32)
                                    .background(Color.darkpurple)
                                    .clipShape(Circle())
                                
                            }
                            
                        }
                        
                        Divider()
                            .overlay(Color.darkwhite)
                        
                        Text(isFrench ? "Tu seras automatiquement le premier joueur du salon." : "You will automatically be the first player in the room.")
                            .font(.caption)
                            .foregroundStyle(.darkwhite)
                        
                        
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.darkwhite.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    
                    //Create
                    Button {
                        creerNouveauSalon()
                    } label: {
                        
                        HStack {
                            
                            Image(systemName: "plus.circle.fill")
                            
                            Text(isFrench ? "Créer mon salon" : "Create my room")
                                .bold()
                                .foregroundStyle(.bg)
                            
                        }
                        .foregroundStyle(.darkpurple)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.darkwhite)
                        .clipShape(Capsule())
                        .shadow(color: .darkpurple, radius: 2, y: 4)
                        
                    }
                    .disabled(salonName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || jeuSelectionne == nil || utilisateursConnectes.first == nil)
                    .opacity(salonName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || jeuSelectionne == nil || utilisateursConnectes.first == nil ? 0.5 : 1)
                    
                }//Fin de ma vstack
                .padding()
                
            }//Fin de ma scrollview
            
        }//Fin de ma zstack princip
        .navigationDestination(item: $salonCree) { salon in
        
            SocialDetailView(salon: salon)
            
        }
    }
    
    //Fonction de creation de salon callback de notre salonData
    private func creerNouveauSalon() {
        
        guard
            let utilisateur = utilisateursConnectes.first,
            let jeu = jeuSelectionne
                else {
            return
        }
            
        let nom = salonName.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !nom.isEmpty else {
            return
        }
        
        if let nouveauSalon = creerSalon(salonName: nom, salonLanguage: salonLanguage, salonMood: salonMood, salonMaxPlayers: salonMaxPlayers, salonCreator: utilisateur, salonGame: jeu, context: context)
        {
            //On ferme le formulaire
            dismiss()
            
            //On ouvre la page detail
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                
                salonCree = nouveauSalon
                
            }
            
        }
        
    }
}

#Preview {

    let container = try! ModelContainer(
        for: User.self, Game.self, Salon.self,
        configurations: ModelConfiguration(
            isStoredInMemoryOnly: true
        )
    )

    return CreateSalonView()
        .modelContainer(container)
}
