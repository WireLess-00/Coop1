//
//  GameCardResultView.swift
//  Coop1
//
//  Created by Apprenant 101 on 09/12/2026.
//

import SwiftUI

struct GameCardResultView: View {
    let game: Game
    
    var body: some View {
        VStack(alignment: .leading) {
            ZStack (alignment: .topTrailing) {
                AsyncImage(url: game.gameImage) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 150, height: 210)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                RatingBadgeView(rating: game.gameRating)
                    .padding(8)
            }
                    

            Text(game.gameName)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.black)
                .lineLimit(1)
                .frame(width: 150, alignment: .leading) // le nom ne dépasse pas la largeur de l'image
                }
            }
    }

#Preview {
   // GameCardResultView(game:)
}
