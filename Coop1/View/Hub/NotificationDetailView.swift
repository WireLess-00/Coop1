//
//  NotificationDetailView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI

struct NotificationDetailView: View {
    @State private var presentNotifications: [Notification] = notifications

    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            List {
                ForEach(presentNotifications) { notif in
                    CardNotifView(notif: notif)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .listRowBackground(Color.clear)
                        .listRowSeparator(.hidden)
                        .listRowInsets(EdgeInsets(top: 6, leading: 0, bottom: 6, trailing: 0))
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                withAnimation {
                                    presentNotifications.removeAll { $0.id == notif.id }
                                }
                            } label: {
                                Image(systemName: "trash")
                            }
                        }
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .padding(.top, 12)
        }
        .navigationTitle("Notifications")
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

#Preview {
    NavigationStack {
        NotificationDetailView()
    }
}
