//
//  LibraryFilterViewModel.swift
//  Coop1
//
//  Created by Apprenant 102 on 04/12/2026.
//

import Foundation

enum LibrarySortOption: String, CaseIterable {
    case az = "A à Z"
    case rating = "Meilleure note"
}

@Observable
class LibraryFilterViewModel {
    var sortOption: LibrarySortOption = .az

    func filteredGames(_ games: [Game]) -> [Game] {
        switch sortOption {
        case .az:
            return games.sorted { $0.gameName.localizedCaseInsensitiveCompare($1.gameName) == .orderedAscending }
        case .rating:
            return games.sorted { $0.gameRating > $1.gameRating }
        }
    }
}
