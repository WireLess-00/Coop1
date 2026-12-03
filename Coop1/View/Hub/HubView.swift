//
//  HubBView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct HubView: View {
    @Binding var selectedTab: Int // Permet de l'utiliser et de le transmettre (à ButtonProfilView)
    @Query private var users: [User] // Permettra de recuperer les donnees enregistrer par la page de co
    @State private var isSheetPresented = false
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color.bg
                    .ignoresSafeArea()
                VStack {
                Button("affihcher les users") {
                print(users)
                }
                }

                
                HStack {
                    Text("Hub")
                        .font(.system(size: 35, weight: .bold))
                        .foregroundStyle(.darkwhite)
                    Spacer()
                    // Passe testUsers[0] pour afficher un test et transmet $selectedTab pour changer d'onglet
                    //if let testUserCo = users.first {
                    //  ButtonProfileView(user: currentUser, selectedTab: $selectedTab)
                    //}
                    // On recupèrera le premier user pour le stoker et ensuite ont l'affichera à la place du user test intancié
                    ButtonProfileView(user: testUsers[0], selectedTab: $selectedTab)
                    ZStack(alignment: .topTrailing) {
                        NavigationLink(destination: NotificationDetailView()) {
                            Image(systemName: "bell")
                                .font(.system(size: 28, weight: .regular))
                                .foregroundColor(.darkwhite)
                            if !notifications.isEmpty {
                                Circle()
                                    .fill(.darkpurple)
                                    .stroke(.bg, lineWidth: 1.5)
                                    .frame(width: 8, height: 8)
                                    .offset(x: -20, y: -6)
                            }
                        }
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    HubView(selectedTab: .constant(2)) // Fabrique un faux Binding<Int> bloqué sur 2 car il en a besoin car je lui passe en haut
        .modelContainer(for: User.self) // Récupère les données swift Data User
    // (user: testUsers[0], selectedTab: .constant(2))
}

