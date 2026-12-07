//
//  CardNotifView.swift
//  Coop1
//
//  Created by Apprenant 102 on 04/12/2026.
//

import SwiftUI

struct CardNotifView: View {
    let notif: Notification

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(white: 0.4))
                .shadow(color: .darkpurple, radius: 2, y: 4)

            HStack(alignment: .top, spacing: 6) {
                Image(notif.notifTmage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 58, height: 58)
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 4) {
                    HStack(alignment: .firstTextBaseline, spacing: 8) {
                        Text(notif.notifTitle)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .lineLimit(1)

                        Spacer(minLength: 8)

                        Text(notif.notifTime)
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                            .fixedSize()
                    }

                    Text(notif.notifDescription)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.85))
                        .lineLimit(2)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .padding(.horizontal, 14)
            .padding(.top, 11)
        }
        .frame(width: 360, height: 80)
    }
}

#Preview {
    ZStack {
        Color.bg
            .ignoresSafeArea()
        VStack(spacing: 12) {
            CardNotifView(notif: notifications[0])
            CardNotifView(notif: notifications[1])
            CardNotifView(notif: notifications[2])
        }
    }
}
