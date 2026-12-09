//
//  RatingBadgeView.swift
//  Coop1
//
//  Created by Apprenant 102 on 09/12/2026.
//

import SwiftUI

struct RatingBadgeView: View {
    let rating: Double

    var body: some View {
        HStack(spacing: 3) {
            Image(systemName: "star.fill")
                .font(.system(size: 9))
            Text("\(rating, specifier: "%.1f")")
                .font(.caption2.bold())
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(Capsule().fill(Color.darkpurple))
        .overlay(Capsule().stroke(.white.opacity(0.3), lineWidth: 1))
    }
}
