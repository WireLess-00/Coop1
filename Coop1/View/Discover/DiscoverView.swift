//
//  DiscoverView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI

struct DiscoverView: View {
    
    @State private var criteria = GameCriteria()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.bg
                    .ignoresSafeArea()
                ScrollView {
                    VStack (alignment: .leading) {
                        Text("À quoi on joue ?")
                            .font(.system(size: 35, weight: .bold))
                            .foregroundStyle(.darkwhite)
                            .padding(.vertical, 20)
                        
                        Text("En panne d'inspiration ? ")
                            .foregroundStyle(.darkwhite)
                        Text("Laisse-nous t'aider à choisir le meilleur jeu pour ta session.")
                            .foregroundStyle(.darkwhite)
                            .padding(.bottom, 20)
                        
                        // Les moods
                        Text("Ton mood (2 maximum) :")
                            .foregroundStyle(.darkwhite)
                            .font(.system(size: 24, weight: .bold))
                        HStack (spacing: 20) {
                            ForEach(Mood.allCases) { mood in
                                QuizChipView(title: mood.rawValue, chipIsSelected: criteria.selectedMoods.contains(mood)) {
                                    if criteria.selectedMoods.contains(mood) {
                                        criteria.selectedMoods.remove(mood) // permet d'enlever le mood si on reclique sur un mood sélectionné
                                    } else if criteria.selectedMoods.count < 2 {
                                        criteria.selectedMoods.insert(mood) // si l'utilisateur n'a pas atteint la limite de 2 moods, ajoute le mood sélectionné
                                    }
                                }
                            }
                        }
                        .padding(.bottom, 20)
                        
                        // Les PlayMode
                        Text("Seul ou à plusieurs ?")
                            .foregroundStyle(.darkwhite)
                            .font(.system(size: 24, weight: .bold))
                        HStack (spacing: 20) {
                             /* ForEach(PlayMode.allCases) mode in
                            QuizChipView(title: mode.rawValue, chipIsSelected: criteria.selectedPlayMode == mode) {
                                criteria.selectedPlayMode = mode
                            } */
                             }
                            
                            
                            // Le slider pour le temps avec binding et formattedTime
                            
                            // Un ForEach pour les genres : utiliser LazyVGrid pour faire revenir les pastilles à la ligne
                            
                            // Le bouton final "Trouver mon jeu", bien le désactiver tant que formIsComplete est false
                            
                            // Je crois que je vais enlever le bouton "Surprenez moi" car pas de sens en fait, il faudrait récupérer les préférences de l'utilisateur depuis son profil et c'est trop galère
                        }
                        .padding(.leading)
                    }
                }
            }
        }
    }

#Preview {
    DiscoverView()
}
