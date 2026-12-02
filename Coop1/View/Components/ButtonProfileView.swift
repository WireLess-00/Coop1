//
//  ButtonProfileView.swift
//  Coop1
//
//  Created by Apprenant 102 on 01/12/2026.
//

import SwiftUI
import SwiftData

struct ButtonProfileView: View {
    let user: User // Permet d'utiliser les valeurs de User
    @Binding var selectedTab: Int // Lien vers selectedTab : TabuView
    var body: some View {
        
        Button {
            selectedTab = 4 // Permet donc de changer de view grâce à la TabBar
        } label: {
            HStack(spacing: 8) {
                ZStack(alignment: .bottomTrailing) {
                    AsyncImage(url: URL(string: user.userAvatar)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 32, height: 32)
                    .clipShape(Circle())
                    
                    Circle()
                        .stroke(.darkwhite, lineWidth: 2)
                        .frame(width: 32, height: 32)
                    // Pastille verte affichée si l'utilisateur est connecté
                    if user.userIsConnected {
                        Circle()
                            .fill(.green)
                            .stroke(.bg, lineWidth: 1.5)
                            .frame(width: 10, height: 10)
                    }
                }

                Text(user.userPseudo)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.darkwhite)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background {
                Color.clear
                    .glassEffect(
                        .clear.interactive(),
                        in: .rect(cornerRadius: 12)
                    )
            }
        }
    }
}

#Preview {
    ButtonProfileView(user: testUsers[0], selectedTab: .constant(2)) // fabrique un faux Binding<Int> bloqué sur 2 car il en a besoin car je lui passe en haut
        // Pour swift Data il faudra passer users.first quand la page de co sera fonctionnel
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.bg)
}
