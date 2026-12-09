//
//  NotificationDetailView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI

struct NotificationDetailView: View {
    // Copie locale pour pouvoir supprimer des notifications à l'écran
    @State private var presentNotifications: [Notification] = notifications

    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()

            List {
                ForEach(presentNotifications) { notif in
                    CardNotifView(notif: notif)
                    .frame(maxWidth: .infinity, alignment: .center)
                    // Rend le fond de la liste transparent
                    .listRowBackground(Color.clear)
                    // Supprime la ligne grise de séparation par défaut entre les éléments de la liste
                    .listRowSeparator(.hidden)
                    // Enlève les marges par défaut de la List et espace les cards
                    .listRowInsets(EdgeInsets(top: 6, leading: 0, bottom: 6, trailing: 0))
                    // Animation ballayage vers la gauche (edge: .trailing) ; allowsFullSwipe  : Supprime directement si on glisse jusqu'au bout
                    .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                        // Pour détruire
                        Button(role: .destructive) {
                            // Anime la destruction de la carte
                            withAnimation {
                                // Retire la notification correspondante du tableau local (de cette vue) grâce à son id
                                presentNotifications.removeAll { $0.id == notif.id }
                            }
                        } label: {
                            Image(systemName: "trash")
                        }
                        .tint(.darkpurple)
                    }
                }
            }
            // Cache le fond par défaut de la List
            .scrollContentBackground(.hidden)
            .contentMargins(.top, 0, for: .scrollContent)
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack {
                    Text("Notifications")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.darkwhite)
                    Spacer()
                }
                .padding(.trailing, 150)
            }
        }
    }
}

#Preview {
    NavigationStack {
        NotificationDetailView()
    }
}
