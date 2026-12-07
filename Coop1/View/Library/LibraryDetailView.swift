//
//  LibraryDetailView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI

struct LibraryDetailView: View {
    var body: some View {
        ZStack {
                    Color.black.ignoresSafeArea()

                    AsyncImage(url: URL(string: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png")) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                            .tint(.white)
            }
        }
    }
}

#Preview {
    LibraryDetailView()
}
