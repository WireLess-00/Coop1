//
//  DiscoverView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI

struct DiscoverView: View {
    
    @State private var criteria = GameCriteria()
    let columns = [GridItem(.adaptive(minimum: 160))]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.bg
                    .ignoresSafeArea()
                ScrollView {
                    VStack (alignment: .leading) {
                        Text("À quoi on joue ?")
                            .font(.system(size: 35, weight: .bold))
                            .foregroundStyle(.darkpurple).shadow(radius: 9)
                            .padding(.vertical, 20)
                        
                        Text("En panne d'inspiration ? ")
                            .foregroundStyle(.darkwhite)
                        Text("Laisse-nous t'aider à choisir le meilleur jeu pour ta session.")
                            .foregroundStyle(.darkwhite)
                            .padding(.bottom, 20)
                        
                        // Les moods
                        Text("Ton mood (2 maximum) : ")
                            .foregroundStyle(.darkwhite)
                            .font(.system(size: 24, weight: .bold))
                        LazyVGrid(columns: columns, alignment: .center, spacing: 10) {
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
                        LazyVGrid(columns: columns, alignment: .center, spacing: 10) {
                            
                            ForEach(PlayMode.allCases) { mode in
                                QuizChipView(title: mode.rawValue, chipIsSelected: criteria.selectedPlayMode == mode) {
                                    criteria.selectedPlayMode = (criteria.selectedPlayMode == mode) ? nil : mode // si la pastille est déjà cochée, elle se décoche
                                }
                            }
                            
                        }
                        .padding(.bottom, 20)
                        
                        // La plateforme
                        Text("Quelle plateforme ?")
                            .foregroundStyle(.darkwhite)
                            .font(.system(size: 24, weight: .bold))
                        LazyVGrid(columns: columns, alignment: .center, spacing: 10) {
                            ForEach(PlatformGroup.allCases) { platform in
                                QuizChipView(title: platform.rawValue, chipIsSelected: criteria.selectedPlatformGroup == platform) {
                                    criteria.selectedPlatformGroup = (criteria.selectedPlatformGroup == platform) ? nil : platform
                                }
                            }
                        }
                        .padding(.bottom, 20)
                        
                        // Le slider pour le temps disponible
                        Text("Combien de temps ?")
                            .foregroundStyle(.darkwhite)
                            .font(.system(size: 24, weight: .bold))
                            .padding(.bottom, 20)
                        Text(formattedTime(minutes: criteria.selectedAvailableTime))
                            .foregroundStyle(.darkwhite)
                            .font(.system(size: 30, weight:.regular))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        Slider(value: Binding(
                            get: { Double(criteria.selectedAvailableTime) },
                            set: { criteria.selectedAvailableTime = Int($0) }),
                               in: 0...240, step: 5)
                        .tint(.darkpurple)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                            
                        // Les genres
                        Text("Ambiance (optionnel, 3 max) :")
                            .foregroundStyle(.darkwhite)
                            .font(.system(size: 24, weight: .bold))
                            .padding(.bottom, 20)
                        LazyVGrid(columns: columns, alignment: .center, spacing: 10) {
                            ForEach(Genre.allCases) { genre in
                                QuizChipView(title: genre.rawValue, chipIsSelected: criteria.selectedGenres.contains(genre)) {
                                    if criteria.selectedGenres.contains(genre) {
                                        criteria.selectedGenres.remove(genre)
                                    } else if criteria.selectedGenres.count < 3 {
                                        criteria.selectedGenres.insert(genre)
                                    }
                                }
                            }
                        }
                        .padding(.bottom, 20)
                            
                        // Le bouton final "Trouver mon jeu"
                        NavigationLink {
                            DiscoverResultView(criteria: criteria)
                            } label: {
                                HStack {
                                    Spacer()
                                    Text("Trouver mon jeu")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundStyle(.darkwhite)
                                    
                                    .padding(.horizontal, 28)
                                    .padding(.vertical, 12)
                                    .background(criteria.formIsComplete ? Color.darkpurple : Color.gray.opacity(0.4)) // grise le bouton quand il est désactivé
                                    .clipShape(RoundedRectangle(cornerRadius: 25))
                                    .overlay(Capsule().stroke(.white.opacity(0.25), lineWidth: 1))
                                    Spacer()
                                }
                                }
                                .disabled(!criteria.formIsComplete) // désactive le bouton tant que les critères obligatoires ne sont pas remplis
                                .padding(.bottom,10)
                        
                        // Message d'erreur si l'utilisateur n'a pas rempli les critères obligatoires
                        if !criteria.formIsComplete {
                            Text("Critères obligatoires manquants pour lancer la recherche : \(criteria.missingFields.joined(separator: ", ")).") // joined permet de coller les éléments du tableau en un seul String, et separator de les séparer avec une virgule
                                .font(.footnote)
                                .foregroundStyle(.red)
                                .frame(maxWidth: .infinity)
                                .multilineTextAlignment(.center)
                        }
                        }
                        }
                        .padding()
                    }
                }
            }
        }

#Preview {
    DiscoverView()
}
