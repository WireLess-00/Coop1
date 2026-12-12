//
//  FriendProfileActions.swift
//  Coop1
//
//  Created by Apprenant 102 on 12/12/2026.
//

import SwiftUI
import SwiftData

extension FriendProfileView {
    // ajoute ou retire l'ami sur le compte connecté, puis sauvegarde
    func toggleFriend() {
        guard let current = currentUser else { return }
        if let idx = current.userFriends.firstIndex(where: { $0.userId == friend.userId }) {
            current.userFriends.remove(at: idx)
        } else {
            current.userFriends.append(friend)
        }
        try? context.save()
    }

    // baisse l'endorsement quand on signale le profil
    func reportUser() {
        friend.userEndorse -= 1
        try? context.save()
    }
}
