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
    
    //filtrer les salons selon la recherche
    var salonsFiltres: [Salon] {
        salons.filter { salon in
            searchText.isEmpty || salon.salonName.localizedCaseInsensitiveContains(searchText) || salon.salonGame.gameName.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    //regrouper les salons par jeu
    var salonsParJeu: [String: [Salon]] {
        Dictionary(grouping: salonsFiltres) {
            $0.salonGame.gameName
        }
    }
        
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
                        
                        Text("Salons trouvés : \(salons.count)")
                            .foregroundStyle(.white)
                        
                        ScrollView {
                            
                            VStack(spacing: 8) {
                                
                                ForEach(salonsParJeu.keys.sorted(), id: \.self) {jeu in
                                    
                                    VStack {
                                        
                                        Text(jeu)
                                            .font(.title2)
                                            .bold()
                                            .foregroundStyle(.darkwhite)
                                        
                                        ForEach(salonsParJeu[jeu] ?? [], id: \.salonID) { salon in
                                        
                                            SalonCardView(salon: salon)
                                            
                                        }
                                    }
                                    
                                }
                            }
                            .padding()
                        }//fin de ma scrollview
                        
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
                        
                    }//fin de ma vstack
                    
                }//fin de ma zstack
                
            }//fin de ma navstack
            
        }
    }

#Preview {
    SocialView()
        .modelContainer(
            for: [Salon.self, Game.self, User.self],
            inMemory: true
        )
}
