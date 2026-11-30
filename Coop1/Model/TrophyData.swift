//
//  TrophyData.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import Foundation
import SwiftData

@Model
final class Trophy: Identifiable {
    var trophyId = UUID()
    var trophyName : String
    var trophyImage : String
    var trophyDescription : String
    var trophyGame : Game
    var trophyUser : User
    var trophyProgress : Int
    var trophyDate : Date
    
    init(trophyId: UUID = UUID(), trophyName: String, trophyImage: String, trophyDescription: String, trophyGame: Game, trophyUser: User, trophyProgress: Int, trophyDate: Date) {
        self.trophyId = trophyId
        self.trophyName = trophyName
        self.trophyImage = trophyImage
        self.trophyDescription = trophyDescription
        self.trophyGame = trophyGame
        self.trophyUser = trophyUser
        self.trophyProgress = trophyProgress
        self.trophyDate = trophyDate
    }
}
