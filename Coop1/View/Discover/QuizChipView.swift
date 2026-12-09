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
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(chipIsSelected ? Color.darkpurple : Color.darkwhite)
                        .foregroundStyle(chipIsSelected ? .darkwhite : .darkpurple)
                        .clipShape(Capsule())
                    }
                    .accessibilityAddTraits(chipIsSelected ? .isSelected : []) // permet aux personnes malvoyantes qui utilisent VoiceOver d'avoir l'info quand le bouton est sélectionné "Title, bouton, sélectionné"
                }
            }


#Preview {
    QuizChipView(title: "Chill", chipIsSelected: false, action: {})
    QuizChipView(title: "Chill", chipIsSelected: true, action: {})
}
