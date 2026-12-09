//
//  NewData.swift
//  Coop1
//
//  Created by Apprenant 102 on 05/12/2026.
//

import Foundation

struct New: Identifiable {
    let id = UUID()
    let newTitle: String
    let newImageURL: String
    let newBadge: NewsBadge
    let newPlatforms: [Platform]
    let newDateText: String
    let newAuthor: String
    let newHook: String
    let newDescription: String
    let newGameName: String?
    let newURL: String

    // Transforme [.ps5, .xboxseries] en "PS5/XboxSeries"
    var newPlatformsText: String {
        var result = ""
        for platform in newPlatforms {
            if !result.isEmpty {
                result += "/"
            }
            result += platform.rawValue
        }
        return result
    }
}

let newsList: [New] = [
    New(
        newTitle: "Grand Theft Auto VI est enfin là : direction l'État de Leonida !",
        newImageURL: "https://i.imgur.com/3DRIq2X.png",
        newBadge: .new,
        newPlatforms: [.ps5, .xboxseries],
        newDateText: "25 Nov.2026",
        newAuthor: "Le Whoop",
        newHook: "Le dernier opus de la licence Grand Theft Auto se rend dans l'État de Leonida, qui abrite les rues baignées de néons de Vice City et de ses environs.",
        newDescription: """
        Plongez dans le monde ouvert le plus ambitieux de Rockstar Games aux côtés de Jason et Lucia, un duo explosif pris au piège d'un vaste complot criminel.

        Des néons mythiques de Vice City aux marécages infestés d'alligators de Grassrivers, explorez six régions ultra-immersives avec la plus grande bande-son de l'histoire de la saga, désormais écoutable même à pied grâce aux podcasts sur smartphone !

        Prêt à tout risquer sous le soleil de Vice City ?
        """,
        newGameName: "Grand Theft Auto VI",
        newURL: "https://store.rockstargames.com/fr/game/buy-gta-vi"
    ),
    New(
        newTitle: "Patch 26 : League of Legends fait peau neuve dans la Faille !",
        newImageURL: "https://cmsassets.rgpub.io/sanity/images/dsfx7636/news_live/606e9cb110e8ebce8d310a3d2d7159ff56cf14ef-1920x1092.jpg?accountingTag=LoL?w=1200&h=630&fm=webp&fit=crop&crop=center",
        newBadge: .update,
        newPlatforms: [.pc],
        newDateText: "24 Nov.2026",
        newAuthor: "Le Whoop",
        newHook: "Riot Games déploie le Patch 26 avec une refonte majeure des objectifs de la jungle, de nouveaux objets mythiques et un équilibrage complet des champions.",
        newDescription: """
        Redécouvrez la Faille de l'invocateur sous un nouveau jour grâce à des ajustements stratégiques qui dynamisent chaque phase de partie, de l'early game aux teamfights décisifs.

        Entre la refonte des runes clés, l'arrivée de nouveaux équipements pour les mages et tireurs, ainsi que des améliorations de visibilité en combat, la méta promet de nombreux bouleversements en classée !

        Prêt à grimper le ladder dès cette saison ?
        """,
        newGameName: "League Of Legends",
        newURL: "https://www.leagueoflegends.com/fr-fr/download/"
    ),
    New(
        newTitle: "Witchbrook est disponible en précommande",
        newImageURL: "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1846700/ad1c27a409fd8c2c485580019f26d6ca9854de76/capsule_616x353.jpg?t=1795105957",
        newBadge: .preorder,
        newPlatforms: [.pc, .nintendoswitch1],
        newDateText: "22 Nov.2026",
        newAuthor: "Le Whoop",
        newHook: "Préparez votre baguette et rejoignez l'académie de magie de Mossport dans cette simulation de vie pleine de charme.",
        newDescription: """
        Plongez dans le quotidien envoûtant de Mossport, une ville côtière pittoresque où vous apprendrez l'art de la sorcellerie tout en gérant votre vie d'étudiant.

        Assistez à vos cours de magie, cultivez des plantes rares dans votre serre, préparez des potions et explorez les boutiques animées de la ville en coopération jusqu'à 4 joueurs !

        Prêt à recevoir votre lettre d'admission à Witchbrook ?
        """,
        newGameName: "Witchbrook",
        newURL: "https://www.witchbrook.com/"
    )
]
