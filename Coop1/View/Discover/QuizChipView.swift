//
//  QuizChipView.swift
//  Coop1
//
//  Created by Apprenant 101 on 08/12/2026.
//

import SwiftUI

struct QuizChipView: View {
    let title: String
    let chipIsSelected: Bool
    let action: () -> Void // L'action du bouton est vide pour l'instant, pour pouvoir le réutiliser pour les différents critères (avec .insert etc). Il ne reçoit rien () et ne renvoie rien (void)

        var body: some View {
            Button(action: action) {
                        HStack(spacing: 4) {
                            if chipIsSelected { Image(systemName: "checkmark") } // Ajoute un checkmark en plus du changement de couleur pour bien montrer que le bouton est sélectionné
                            Text(title)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)  // si ça ne rentre pas, le texte peut rétrécir jusqu'à 80 % de sa taille
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity) // élargis la taille de la pastille au maximum d'espace disponible, donc elle prendra le maximum d'espace qu'elle peut dans la LazyVGrid
                        .background(chipIsSelected ? Color.darkpurple : Color.darkwhite)
                        .foregroundStyle(chipIsSelected ? .darkwhite : .darkpurple)
                        .clipShape(Capsule())
                        .shadow(color: .darkpurple, radius: 2, y: 4)
                    }
                    .accessibilityAddTraits(chipIsSelected ? .isSelected : []) // permet aux personnes malvoyantes qui utilisent VoiceOver d'avoir l'info quand le bouton est sélectionné "Title, bouton, sélectionné"
                }
            }


#Preview {
    QuizChipView(title: "Chill", chipIsSelected: false, action: {})
    QuizChipView(title: "Chill", chipIsSelected: true, action: {})
}
