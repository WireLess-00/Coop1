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
    @Previewable @State var selectedTab = 2
    
    let previewUser = User(
        userMail: "lulu@mail.com",
        userPseudo: "Lulubellule",
        userPassword: "1234",
        userAvatar: "https://static.vecteezy.com/ti/vecteur-libre/p1/26310904-vecteur-de-une-colore-libellule-dessin-sur-une-vibrant-bleu-contexte-gratuit-vectoriel.jpg",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill"
    )
    
    ZStack {
        Color.bg.ignoresSafeArea()
        ButtonProfileView(user: previewUser, selectedTab: $selectedTab)
    }
    .modelContainer(for: [User.self, Game.self], inMemory: true)
}
