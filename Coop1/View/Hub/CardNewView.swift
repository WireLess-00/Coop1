//
//  CardNewView.swift
//  Coop1
//
//  Created by Apprenant 102 on 05/12/2026.
//

import SwiftUI

struct CardNewView: View {
    let news: New

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.darkwhite)
                .shadow(color: .darkpurple, radius: 1, y: 5)

            VStack(alignment: .leading, spacing: 10) {
                AsyncImage(url: URL(string: news.newImageURL)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(maxWidth: .infinity)
                .frame(height: 120)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 12))

                Text(news.newTitle)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundStyle(.black)
                    .lineLimit(2)
                    .frame(height: 44, alignment: .topLeading)

                Text(news.newBadge.rawValue)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 5)
                    .background(.darkpurple, in: Capsule())
                    .shadow(color: .white, radius: 0)
                    .shadow(color: .black, radius: 1.5)
            }
            .padding(12)
        }
        .frame(width: 275, height: 235)
    }
}

#Preview {
    ZStack {
        Color.bg.ignoresSafeArea()
        CardNewView(news: newsList[0])
    }
}
