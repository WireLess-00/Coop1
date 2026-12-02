//
//  NotifData.swift
//  Coop1
//
//  Created by Apprenant 102 on 01/12/2026.
//

import Foundation

struct Notification: Identifiable {
    let id = UUID()
    var notifTitle: String
    var notifTmage: String
    var notifTime: String
    var notifDescription: String
}

var notifications: [Notification] = [
    Notification(notifTitle: "Demande d'amis", notifTmage: "Notif1", notifTime: "", notifDescription: "Vous n’avez aucune demande en attente"),
    Notification(notifTitle: "Nouveau Trophée", notifTmage: "Notif2", notifTime: "Il y a 20 minutes", notifDescription: "Succès débloqué ! - Overwatch 2"),
    Notification(notifTitle: "Nouvelle Sortie - GTA VI", notifTmage: "Notif3", notifTime: "Il y a 3 heures", notifDescription: "Sorti sur PlayStation 5 et Xbox Series X|S")
]
