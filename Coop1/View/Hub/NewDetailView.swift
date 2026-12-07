//
//  NewDetailView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI

struct DetailNewView: View {
    let news: New
    var game: Game? = nil // Jeu lié à la news
    @Environment(\.openURL) private var openURL // Pour ouvrir un lien externe

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ZStack(alignment: .bottomTrailing) {
                    AsyncImage(url: URL(string: news.newImageURL)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(height: 210)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .overlay(alignment: .topTrailing) {
                        Text(news.newBadge.rawValue)
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(.darkpurple, in: Capsule())
                            .padding(10)
                    }

                    Text(news.newPlatformsText)
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.black.opacity(0.7), in: RoundedRectangle(cornerRadius: 8))
                        .padding(10)
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))

                Text(news.newTitle)
                    .font(.title3.bold())
                    .foregroundStyle(.darkwhite)

                Text("Publié le \(news.newDateText) • Par \(news.newAuthor)")
                    .font(.caption)
                    .foregroundStyle(.darkwhite.opacity(0.75))

                Text(news.newHook)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.darkpurple)

                Text(news.newDescription)
                    .font(.subheadline)
                    .foregroundStyle(.darkwhite.opacity(0.9))

                // Lien vers la LibraryDetailView
                NavigationLink {
                    if let game {
                        LibraryDetailView(game: game)
                    } else {
                        Text("Aucun jeu associé")
                    }
                } label: {
                    ZStack {
                        Capsule()
                            .fill(.bg.opacity(0.15))
                            .stroke(.white, lineWidth: 0.5)

                        HStack(spacing: 6) {
                            Image(systemName: "gamecontroller.fill")
                            Text("Voir la fiche du jeu")
                            Image(systemName: "chevron.right")
                                .font(.caption2.bold())
                        }
                        .font(.subheadline)
                        .foregroundStyle(.darkpurple)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                    }
                    .fixedSize()
                }

                Button {
                    // Transformer le string en URL
                    if let url = URL(string: news.newURL) {
                            openURL(url)
                        }
                } label: {
                    Text(news.newBadge.defaultButtonTitle)
                        .font(.headline.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(.darkpurple, in: Capsule())
                }
                .padding(.top, 3)
            }
            .padding([.horizontal, .bottom])
            .padding(.top, 1)
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack {
                    Text("Nouveautés")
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
        DetailNewView(news: newsList[1])
    }
}
