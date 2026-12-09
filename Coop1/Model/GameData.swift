//
//  GameData.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import Foundation
import SwiftData

@Model
final class Game: Identifiable {
    var gameId = UUID()
    var gameName : String
    var gamePlatforms : [Platform]
    var gameImage : URL?
    var gameLogo : URL?
    var gameDescription : String
    var gameGenres : [Genre]
    var gameReleaseYear : Int
    var gameStudio : String
    var gameMood : [Mood]
    var gameMultiOrSolo : [PlayMode]
    var gameEstimatedTime : Int // durée moyenne d'une session de jeu
    var gameRating : Double
    
    init(gameId: UUID = UUID(), gameName: String, gamePlatforms: [Platform], gameImage: String, gameLogo: String, gameDescription: String, gameGenres: [Genre], gameReleaseYear: Int, gameStudio: String, gameMood: [Mood], gameMultiOrSolo: [PlayMode], gameEstimatedTime: Int, gameRating: Double) {
        self.gameId = gameId
        self.gameName = gameName
        self.gamePlatforms = gamePlatforms
        self.gameImage = URL(string: gameImage)
        self.gameLogo = URL(string: gameLogo)
        self.gameDescription = gameDescription
        self.gameGenres = gameGenres
        self.gameReleaseYear = gameReleaseYear
        self.gameStudio = gameStudio
        self.gameMood = gameMood
        self.gameMultiOrSolo = gameMultiOrSolo
        self.gameEstimatedTime = gameEstimatedTime
        self.gameRating = gameRating
    }
}

// Fonction pour convertir l'affichage du temps de jeu en "X heure X minutes"
func formattedTime (minutes:Int) -> String {
    if minutes == 0 {
        return "0 min"
    }
    if minutes >= 240 {
        return "4 h ou +"
    }
    
    let hours = minutes / 60 // pour que chaque intervalle de 60min devienne 1h
    let rest = minutes % 60 // L'opérateur % donne le reste d'une division entière, ici on récupère les minutes restantes (en dessous de 60) pour les rajouter à nos heures
    
    if hours == 0 {
        return "\(rest) min"
    }
    if rest == 0 {
        return "\(hours) h"
    }
    else {
        return "\(hours) h \(rest)"
    }
}


// Fonction pour ajouter nos jeux de base dans la base de données SwiftData
func addGames(contextgame: ModelContext) {
    // On va chercher tous les jeux déjà enregistrés dans SwiftData, si pas trouvé, rend un tab vide
    let existingGames = (try? contextgame.fetch(FetchDescriptor<Game>())) ?? []
    // Si la liste n'est pas vide, ça veut dire que les jeux sont déjà là : on s'arrête pour éviter les doublons
    if !existingGames.isEmpty {
        return
    }
    

    // Liste 55 jeux
    let initialGames: [Game] = [
        Game(
            gameName: "Grand Theft Auto VI",
            gamePlatforms: [.ps5, .xboxseries],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocv1v.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo/102b8a9760b12733e92d33d1a7d3b797.png",
            gameDescription: "Explorez l'État ensoleillé de Leonida et les rues vibrantes de Vice City dans un monde ouvert plus vivant que jamais. Entre braquages audacieux, courses-poursuites effrénées et liberté totale, tracez votre propre chemin dans la ville.",
            gameGenres: [.adventure],
            gameReleaseYear: 2026,
            gameStudio: "Rockstar Games",
            gameMood: [.immersive, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 75,
            gameRating: 9.9
        ),
        Game(
            gameName: "Baldur's Gate 3",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co670h.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/71d9945703c17fafe19f7dd1c706d448.png",
            gameDescription: "Rassemblez votre groupe d'aventuriers dans les Royaumes Oubliés et vivez une épopée RPG d'une liberté rare. Chaque dialogue, jet de dé et combat tactique ouvre des possibilités inattendues, en solo comme en coopération.",
            gameGenres: [.rpg, .narative],
            gameReleaseYear: 2023,
            gameStudio: "Larian Studios",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 75,
            gameRating: 9.6
        ),
        Game(
            gameName: "Zelda : Tears of the Kingdom",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co5vmg.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/19e524e7aa887f6311e8b6ae061bf5d7.png",
            gameDescription: "Explorez les terres d'Hyrule, les îles flottant dans les cieux et les mystérieuses profondeurs souterraines. Grâce à vos nouveaux pouvoirs, assemblez vos propres véhicules et trouvez des solutions créatives à chaque obstacle.",
            gameGenres: [.adventure, .enigma],
            gameReleaseYear: 2023,
            gameStudio: "Nintendo",
            gameMood: [.immersive, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 9.6
        ),
        Game(
            gameName: "Red Dead Redemption 2",
            gamePlatforms: [.ps4, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1q1f.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/ff38348a5adb1889dd55c7ccba583c43.png",
            gameDescription: "Vivez la fin de l'ère des hors-la-loi dans l'Amérique de 1899 aux côtés d'Arthur Morgan et de la bande de Van der Linde. Entre chevauchées grandioses, braquages et rencontres mémorables, chaque détail rend ce monde saisissant.",
            gameGenres: [.adventure, .narative],
            gameReleaseYear: 2018,
            gameStudio: "Rockstar Games",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 75,
            gameRating: 9.7
        ),
        Game(
            gameName: "Stardew Valley",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coa93h.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/a15612aee1f0b2fdf1768df0d2688bd1.png",
            gameDescription: "Quittez le tumulte de la ville pour reprendre la vieille ferme de votre grand-père. Cultivez vos champs au fil des saisons, explorez de mystérieuses grottes, liez-vous d'amitié avec les habitants et construisez votre petite vie idéale, seul ou en coop.",
            gameGenres: [.cozy, .rpg, .simulation],
            gameReleaseYear: 2016,
            gameStudio: "ConcernedApe",
            gameMood: [.chill, .fun, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 8.9
        ),
        Game(
            gameName: "Rocket League",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocyri.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/eb3cee21198139fa6a21866d764cc4b8.png",
            gameDescription: "Prenez le volant de voitures équipées de propulseurs pour disputer des matchs de football complètement déjantés. Facile à prendre en main mais redoutable à maîtriser, chaque partie réserve son lot d'arrêts spectaculaires et de buts aériens.",
            gameGenres: [.partygame, .sport],
            gameReleaseYear: 2015,
            gameStudio: "Psyonix",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 15,
            gameRating: 8.6
        ),
        Game(
            gameName: "Hades II",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_1080p/coaknx.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/73aaacf9803fed2a04f802f3f85225e5.png",
            gameDescription: "Incarnez Mélinoé, princesse des Enfers et sorcière accomplie, dans un roguelike d'action haletant où vous affrontez le titan Chronos avec l'aide des dieux de l'Olympe. Chaque tentative vous permet de maîtriser de nouvelles armes, arcanes et bénédictions pour percer les mystères des Enfers et de la Surface.",
            gameGenres: [.rpg, .adventure],
            gameReleaseYear: 2025,
            gameStudio: "Supergiant Games",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 35,
            gameRating: 9.4
        ),
        Game(
            gameName: "Outer Wilds",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co65ac.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/6937a522264a52ef9e2ac283812fd4db.png",
            gameDescription: "Embarquez à bord de votre petit vaisseau spatial pour explorer un système solaire piégé dans une boucle temporelle de 22 minutes. À chaque cycle, votre curiosité et vos découvertes sont vos seules armes pour percer les mystères d'une ancienne civilisation.",
            gameGenres: [.enigma, .narative],
            gameReleaseYear: 2019,
            gameStudio: "Mobius Digital",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 45,
            gameRating: 8.5
        ),
        Game(
            gameName: "Clair Obscur: Expedition 33",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co9gam.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/f18464f69c04be6059cb1240dc4785f6.png",
            gameDescription: "Menez l'Expédition 33 dans un monde poétique inspiré de la Belle Époque pour arrêter la Peintresse avant qu'elle ne frappe à nouveau. Un RPG au tour par tour modernisé par des esquives et parades en temps réel au cœur d'une histoire poignante.",
            gameGenres: [.rpg, .narative],
            gameReleaseYear: 2025,
            gameStudio: "Sandfall Interactive",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 9.2
        ),
        Game(
            gameName: "Animal Crossing: New Horizons",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co3wls.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/7eef53dcebed55c152535e6e01682c80.png",
            gameDescription: "Installez-vous sur une île déserte et façonnez-la selon vos envies au rythme des vraies saisons. Pêchez, chassez les insectes, décorez votre maison et accueillez des voisins attachants dans une ambiance douce et relaxante.",
            gameGenres: [.cozy, .simulation],
            gameReleaseYear: 2020,
            gameStudio: "Nintendo",
            gameMood: [.chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 9.0
        ),
        Game(
            gameName: "Forza Horizon 5",
            gamePlatforms: [.xboxseries, .xboxone, .pc, .ps5],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co3ofx.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/b5e67aaec3dce907ac9de4ec78592fd9.png",
            gameDescription: "Prenez le volant de centaines de bolides d'exception à travers les déserts, jungles et plages du Mexique. Que vous aimiez les courses endiablées ou la balade libre entre amis, le festival Horizon vous offre un terrain de jeu immense.",
            gameGenres: [.sport, .simulation],
            gameReleaseYear: 2021,
            gameStudio: "Playground Games",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 35,
            gameRating: 9.2
        ),
        Game(
            gameName: "Valheim",
            gamePlatforms: [.xboxseries, .xboxone, .pc, .nintendoswitch2, .ps5],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocygu.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/d00f448c26753a69f75336c46e974848.png",
            gameDescription: "Échoué dans un purgatoire viking sauvage, coupez du bois, forgez vos armes et bâtissez votre campement pour affronter des créatures mythologiques. Partez naviguer vers de nouvelles terres seul ou avec votre clan en coopération.",
            gameGenres: [.survival, .adventure, .simulation],
            gameReleaseYear: 2021,
            gameStudio: "Iron Gate Studio",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 75,
            gameRating: 8.9
        ),
        Game(
            gameName: "Celeste",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cob9dh.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/2eace51d8f796d04991c831a07059758.png",
            gameDescription: "Aidez Madeline à gravir le mont Céleste en enchaînant sauts millimétrés et ruées aériennes dans des niveaux exigeants mais ultra-fluides. Derrière ce défi de plateforme se cache une histoire touchante sur le dépassement de soi.",
            gameGenres: [.plateform],
            gameReleaseYear: 2018,
            gameStudio: "Maddy Makes Games",
            gameMood: [.challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 9.2
        ),
        Game(
            gameName: "Super Mario Bros. Wonder",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6nnl.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/13086e65ebec878d9c3cc7224cb49f32.png",
            gameDescription: "Parcourez le Royaume des Fleurs avec Mario et ses amis dans une aventure pleine de surprises. Touchez une fleur prodige pour voir les tuyaux prendre vie, le décor basculer et les niveaux se transformer sous vos yeux.",
            gameGenres: [.plateform, .partygame],
            gameReleaseYear: 2023,
            gameStudio: "Nintendo",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 35,
            gameRating: 9.2
        ),
        Game(
            gameName: "Spiritfarer",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2fe7.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/004bd77f07742ad928539b001cae96da.png",
            gameDescription: "Devenez la passeuse d'âmes et naviguez sur une mer paisible à bord d'un bateau que vous agrandissez et décorez. Cuisinez, cultivez et prenez soin de vos passagers esprits avant de leur dire adieu dans une aventure pleine de tendresse.",
            gameGenres: [.cozy, .narative],
            gameReleaseYear: 2020,
            gameStudio: "Thunder Lotus Games",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 45,
            gameRating: 8.4
        ),
        Game(
            gameName: "Alien : Isolation",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co84mu.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/icon/50abc3e730e36b387ca8e02c26dc0a22/32/256x256.png",
            gameDescription: "Piégé à bord d'une station spatiale à l'abandon, tentez de survivre face à un xénomorphe imprévisible qui réagit au moindre bruit. Sans armes capables de l'arrêter, la discrétion et votre détecteur de mouvements sont vos seuls alliés.",
            gameGenres: [.horror, .survival],
            gameReleaseYear: 2014,
            gameStudio: "Creative Assembly",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 45,
            gameRating: 8.1
        ),
        Game(
            gameName: "The Talos Principle 2",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6jbl.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/4a2dbb0adb2260ac1785b2054163239d.png",
            gameDescription: "Dans un monde peuplé de robots héritiers de l'humanité, explorez une île mystérieuse parsemée d'énigmes architecturales. Entre lasers, manipulateurs de gravité et questions philosophiques, chaque puzzle invite à réfléchir autrement.",
            gameGenres: [.enigma, .narative],
            gameReleaseYear: 2023,
            gameStudio: "Croteam",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 50,
            gameRating: 8.8
        ),
        Game(
            gameName: "Minecraft",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8fu7.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/icon_thumb/cfecdb276f634854f3ef915e2e980c31.png",
            gameDescription: "Plongez dans un monde infini fait de blocs où votre imagination est la seule limite. Récoltez des ressources pour survivre à la nuit, bâtissez des constructions monumentales et partez explorer des cavernes et dimensions mystérieuses avec vos amis.",
            gameGenres: [.adventure, .simulation, .survival],
            gameReleaseYear: 2011,
            gameStudio: "Mojang Studios",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 9.3
        ),
        Game(
            gameName: "League Of Legends",
            gamePlatforms: [.pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coc99o.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/fa3dade3a49305f27f64203452ac954c.png",
            gameDescription: "Rejoignez la Faille de l'invocateur dans ce jeu de stratégie compétitif en équipe où deux camps s'affrontent pour détruire le Nexus adverse. Avec plus de 160 champions aux styles uniques, chaque partie demande réflexion, réflexes et esprit d'équipe.",
            gameGenres: [.strategy],
            gameReleaseYear: 2009,
            gameStudio: "Riot Games",
            gameMood: [.challenge],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 40,
            gameRating: 7.8
        ),
        Game(
            gameName: "Apex Legends",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/codd3d.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/bdcd5f96320d42af21d8ca5b26bbb74c.png",
            gameDescription: "Atterrissez en escouade de trois dans une arène dynamique où seules les équipes les plus soudées survivent. Combinez les compétences de votre Légende à une mobilité ultra-fluide pour surprendre vos adversaires jusqu'au dernier cercle.",
            gameGenres: [.fps],
            gameReleaseYear: 2019,
            gameStudio: "Respawn Entertainment",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 25,
            gameRating: 8.9
        ),
        Game(
            gameName: "Elden Ring",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co4jni.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/c206170ff7bf43d6c7dd073980fb8648.png",
            gameDescription: "Explorez librement l'Entre-terre, un vaste royaume de dark fantasy rempli de secrets, de donjons cachés et de créatures colossales. Chaque victoire face à un boss redoutable procure un sentiment d'accomplissement unique.",
            gameGenres: [.rpg, .adventure],
            gameReleaseYear: 2022,
            gameStudio: "FromSoftware",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 75,
            gameRating: 9.6
        ),
        Game(
            gameName: "Life is Strange 2",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1r7p.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/00e26af6ac3b1c1c49d7c3d79c60d000.png",
            gameDescription: "Après un drame familial qui bouleverse leur quotidien, les frères Sean et Daniel Diaz prennent la route pour fuir et tenter de trouver refuge au Mexique. Face aux épreuves du voyage et à l'éveil d'un pouvoir mystérieux chez Daniel, chacune de vos décisions façonne leur lien et l'issue de leur cavale.",
            gameGenres: [.narative, .enigma],
            gameReleaseYear: 2018,
            gameStudio: "Dontnod Entertainment",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 75,
            gameRating: 7.9
        ),
        Game(
            gameName: "Firewatch",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cob1ts.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/18ebfc41a8d67dd67c0eee50aea9bb9b.png",
            gameDescription: "Passez un été isolé dans une tour de guet au cœur des forêts sauvages du Wyoming, avec pour seul lien humain la voix de votre superviseure au talkie-walkie. Une enquête intimiste et pleine de suspense où chaque dialogue compte.",
            gameGenres: [.narative, .adventure],
            gameReleaseYear: 2016,
            gameStudio: "Campo Santo",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 45,
            gameRating: 8.1
        ),
        Game(
            gameName: "Detroit : Become Human",
            gamePlatforms: [.ps4, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocot9.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/0da800c3a812fd53ac47d2b3c788b60a.png",
            gameDescription: "Dans un futur proche où les androïdes servent les humains, incarnez trois personnages pris dans une révolution naissante. Vos décisions sous pression transforment radicalement le destin de chacun et la fin de l'histoire.",
            gameGenres: [.narative],
            gameReleaseYear: 2018,
            gameStudio: "Quantic Dream",
            gameMood: [.immersive],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 7.8
        ),
        Game(
            gameName: "Civilization VI",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coaaqr.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/icon/4a6762703f33302e6d1e65db02155a47/32/256x256.png",
            gameDescription: "Fondez votre première ville à l'âge de pierre et guidez votre civilisation jusqu'à la conquête spatiale. Diplomatie, culture, science ou guerre : à vous de bâtir un empire capable de résister à l'épreuve du temps.",
            gameGenres: [.strategy],
            gameReleaseYear: 2016,
            gameStudio: "Firaxis Games",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 75,
            gameRating: 8.8
        ),
        Game(
            gameName: "Into the Breach",
            gamePlatforms: [.nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2gjp.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/8be143e16ed986b03216fd8d608c88fd.png",
            gameDescription: "Prenez le contrôle de puissants mechas venus du futur pour protéger les dernières villes humaines face à des créatures souterraines. Chaque tour est un véritable casse-tête tactique où vous connaissez à l'avance les intentions de l'ennemi.",
            gameGenres: [.strategy, .enigma],
            gameReleaseYear: 2018,
            gameStudio: "Subset Games",
            gameMood: [.challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 9.0
        ),
        Game(
            gameName: "Age of Empires IV",
            gamePlatforms: [.xboxseries, .xboxone, .pc, .ps5],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co39tg.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/3156231783935e97c9ac263991fe57cc.png",
            gameDescription: "Revivez les grandes batailles du Moyen Âge en gérant vos ressources, vos remparts et vos armées en temps réel. Que vous aimiez les campagnes historiques ou les duels stratégiques en ligne, chaque partie met votre sens tactique à l'épreuve.",
            gameGenres: [.strategy],
            gameReleaseYear: 2021,
            gameStudio: "Relic Entertainment",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 50,
            gameRating: 8.1
        ),
        Game(
            gameName: "Phasmophobia",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coamcz.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/icon_thumb/8af232d4c85ea16217e3360abe3e680d.png",
            gameDescription: "Entrez dans des maisons hantées en équipe avec des détecteurs, caméras et thermomètres pour identifier l'entité qui s'y cache. Gardez votre sang-froid quand les lumières clignotent et que le fantôme passe à l'attaque.",
            gameGenres: [.horror],
            gameReleaseYear: 2020,
            gameStudio: "Kinetic Games",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 35,
            gameRating: 7.5
        ),
        Game(
            gameName: "EA Sports FC 27",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .nintendoswitch2, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coclfm.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/icon/e255ba0d78af223ff77727dea645f1a1/32/256x256.png",
            gameDescription: "Vivez toute l'intensité du football mondial en solo, en carrière ou en matchs rapides entre amis. Construisez votre club de rêve ou disputez des rencontres nerveuses en 5 contre 5 dans le mode Rush.",
            gameGenres: [.sport],
            gameReleaseYear: 2026,
            gameStudio: "EA Sports",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 25,
            gameRating: 7.4
        ),
        Game(
            gameName: "NBA 2K27",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cock4d.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/c3f1082e56cfbb26b28b185233dc119e.png",
            gameDescription: "Entrez sur le parquet et imposez votre style de jeu, de la création de votre propre joueur jusqu'aux plus grandes finales. Affrontez vos amis en local ou défiez la communauté en ligne dans une ambiance de stade survoltée.",
            gameGenres: [.sport],
            gameReleaseYear: 2026,
            gameStudio: "Visual Concepts",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 7.8
        ),
        Game(
            gameName: "Cities : Skylines II",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coaasz.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/d55806fc21df1c4d6169a951c609275e.png",
            gameDescription: "Partez d'un simple terrain vierge pour bâtir une métropole moderne et vivante. Tracez vos axes routiers, gérez les transports, l'économie et les besoins de milliers d'habitants qui évoluent en temps réel.",
            gameGenres: [.simulation, .strategy],
            gameReleaseYear: 2023,
            gameStudio: "Colossal Order",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 7.4
        ),
        Game(
            gameName: "Call of Duty : MW3",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co7ctx.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/3c6d2f0916bd1e44c75cbe82fb29d95e.png",
            gameDescription: "Plongez au cœur d'opérations militaires intenses avec une campagne rythmée et un multijoueur nerveux sur des cartes emblématiques. Personnalisez votre arsenal et testez vos réflexes dans des modes compétitifs ou en coopération face aux zombies.",
            gameGenres: [.fps],
            gameReleaseYear: 2023,
            gameStudio: "Sledgehammer Games",
            gameMood: [.challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 5.6
        ),
        Game(
            gameName: "The Forest",
            gamePlatforms: [.ps4, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cobyi6.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/155fa09596c7e18e50b58eb7e0c6ccb4.png",
            gameDescription: "Rescapé d'un crash d'avion sur une péninsule sauvage, coupez des arbres, allumez un feu et bâtissez un abri avant la tombée de la nuit. Explorez un réseau de grottes inquiétantes pour survivre et retrouver votre fils disparu.",
            gameGenres: [.survival, .horror],
            gameReleaseYear: 2018,
            gameStudio: "Endnight Games",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 60,
            gameRating: 8.3
        ),
        Game(
            gameName: "Overwatch",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cod5so.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/f15f2020c8dfbe665c036e75c9176f7c.png",
            gameDescription: "Affrontez l'équipe adverse dans des parties nerveuses en 5 contre 5 où chaque héros possède ses propres pouvoirs. Choisissez votre rôle, coordonnez vos capacités ultimes avec vos alliés et renversez le cours du match en quelques secondes.",
            gameGenres: [.fps],
            gameReleaseYear: 2022,
            gameStudio: "Blizzard Entertainment",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 20,
            gameRating: 7.8
        ),
        Game(
            gameName: "The Witcher 3",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coaarl.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/9a886d83823fe9a4c76e065659a9adde.png",
            gameDescription: "Incarnez Geralt de Riv, un chasseur de monstres professionnel lancé à la recherche de sa fille adoptive dans un monde ravagé par la guerre. Chaque contrat et chaque décision morale façonnent une aventure mature, riche et inoubliable.",
            gameGenres: [.rpg, .narative],
            gameReleaseYear: 2015,
            gameStudio: "CD Projekt Red",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 80,
            gameRating: 9.3
        ),
        Game(
            gameName: "Hollow Knight",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocpbl.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/6aa34060a5e07ed26a66ed23cff573a6.png",
            gameDescription: "Descendez dans les profondeurs d'Hallownest, un royaume d'insectes oublié aussi beau que mystérieux. Débloquez de nouvelles capacités, affrontez des boss mémorables et tracez votre propre route dans un monde interconnecté.",
            gameGenres: [.plateform, .adventure],
            gameReleaseYear: 2017,
            gameStudio: "Team Cherry",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 75,
            gameRating: 8.7
        ),
        Game(
            gameName: "Resident Evil 4",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6bo0.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/bd55122154b37dd5297d29c7794bed19.png",
            gameDescription: "Envoyé dans un village isolé d'Europe pour secourir la fille du président, Leon S. Kennedy fait face à une menace terrifiante. Gérez vos munitions avec soin et survivez à des affrontements haletants dans une ambiance oppressante.",
            gameGenres: [.horror, .adventure],
            gameReleaseYear: 2023,
            gameStudio: "Capcom",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 55,
            gameRating: 9.3
        ),
        Game(
            gameName: "Portal 2",
            gamePlatforms: [.xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coaanx.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/eed77a7948ecd4087ef931b0faac64cb.png",
            gameDescription: "Utilisez un pistolet capable de créer deux portails reliés entre eux pour résoudre des salles de test toujours plus ingénieuses. Porté par un humour irrésistible et un mode coopération brillant, c'est un incontournable du jeu de réflexion.",
            gameGenres: [.enigma],
            gameReleaseYear: 2011,
            gameStudio: "Valve",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 35,
            gameRating: 9.5
        ),
        Game(
            gameName: "Mario Kart 8 Deluxe",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co213p.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/66ab6c8853c0a3e70311610fd6e3819b.png",
            gameDescription: "Foncez à toute allure sur des circuits pleins de virages anti-gravité, d'objets imprévisibles et de raccourcis cachés. Le jeu parfait pour des soirées conviviales où une simple carapace bleue peut tout relancer.",
            gameGenres: [.partygame, .sport],
            gameReleaseYear: 2017,
            gameStudio: "Nintendo",
            gameMood: [.fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 20,
            gameRating: 9.2
        ),
        Game(
            gameName: "No Man's Sky",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocnm2.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/60afcfd66e0f46ca245c02137eea6011.png",
            gameDescription: "Décollez sans chargement d'une planète à l'autre dans un univers infini rempli de mondes inexplorés. Récoltez des ressources pour survivre aux climats hostiles, construisez votre base et améliorez votre vaisseau.",
            gameGenres: [.survival, .adventure, .simulation],
            gameReleaseYear: 2016,
            gameStudio: "Hello Games",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 60,
            gameRating: 7.1
        ),
        Game(
            gameName: "Subnautica : Below Zero",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co39ve.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/fd3b98e9942a9a54d497b6ff1f7e30c5.png",
            gameDescription: "Aventurez-vous dans une région arctique glacée de la planète 4546B pour percer le mystère de la disparition de votre sœur. Gérez votre oxygène et votre température corporelle, construisez votre base sous-marine et explorez des grottes gelées comme des abysses inquiétants peuplés de créatures fascinantes.",
            gameGenres: [.survival, .adventure, .horror],
            gameReleaseYear: 2021,
            gameStudio: "Unknown Worlds Entertainment",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 8.2
        ),
        Game(
            gameName: "Fall Guys",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coa7cs.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/062bc199adf3a262d5eefbb88e328e11.png",
            gameDescription: "Lancez-vous dans une course d'obstacles géante et colorée où des dizaines de joueurs s'entrechoquent pour franchir la ligne d'arrivée. Des manches rapides, pleines de chutes improbables et de fous rires garantis.",
            gameGenres: [.partygame, .plateform],
            gameReleaseYear: 2020,
            gameStudio: "Mediatonic",
            gameMood: [.fun],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 20,
            gameRating: 8.0
        ),
        Game(
            gameName: "Overcooked ! All You Can Eat",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co4969.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/4ac745955b6899abd58190f970914e8a.png",
            gameDescription: "Enfilez votre tablier et préparez un maximum de plats dans des cuisines complètement improbables qui bougent ou s'enflamment. Répartissez les tâches en équipe sous la pression du chrono pour éviter le chaos total en cuisine.",
            gameGenres: [.partygame, .simulation],
            gameReleaseYear: 2020,
            gameStudio: "Ghost Town Games",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 25,
            gameRating: 8.4
        ),
        Game(
            gameName: "Destiny 2",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coc89g.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/5f1d7043087ae82ff6a62662b62a0fbc.png",
            gameDescription: "Devenez un Gardien doté de pouvoirs cosmiques et défendez la dernière cité humaine à travers le système solaire. Enchaînez les missions scénarisées, récupérez des équipements exotiques et relevez des raids exigeants en équipe.",
            gameGenres: [.fps, .adventure],
            gameReleaseYear: 2017,
            gameStudio: "Bungie",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 60,
            gameRating: 8.5
        ),
        Game(
            gameName: "Kingdom Hearts",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co30zf.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/44012e792781772d8795acf27fabed2f.png",
            gameDescription: "Armé de la Keyblade, voyagez d'un monde Disney à l'autre aux côtés de Donald et Dingo pour retrouver vos amis disparus. Une aventure pleine de magie, de nostalgie et de combats dynamiques contre les Sans-cœur.",
            gameGenres: [.rpg, .adventure],
            gameReleaseYear: 2002,
            gameStudio: "Square Enix",
            gameMood: [.immersive, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 8.5
        ),
        Game(
            gameName: "Team Fortress 2",
            gamePlatforms: [.pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6rzl.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/44b4596c7a979aa7e4fc820c07fd78fe.png",
            gameDescription: "Choisissez parmi neuf mercenaires au caractère bien trempé et plongez dans des affrontements multijoueur pleins d'humour. Entre stratégie d'équipe, déplacements spectaculaires et ambiance cartoon indémodable, aucune partie ne se ressemble.",
            gameGenres: [.fps, .partygame],
            gameReleaseYear: 2007,
            gameStudio: "Valve",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 30,
            gameRating: 9.2
        ),
        Game(
            gameName: "Unpacking",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2879.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/c2a0a8c53604db59f7c37f4c4fda61f8.png",
            gameDescription: "Sortez des cartons les affaires d'une vie et trouvez la place idéale pour chaque objet au fil des déménagements. Sans chrono ni score, ce jeu zen raconte une histoire intime et touchante simplement à travers les objets du quotidien.",
            gameGenres: [.cozy, .enigma],
            gameReleaseYear: 2021,
            gameStudio: "Witch Beam",
            gameMood: [.chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 8.3
        ),
        Game(
            gameName: "Baba Is You",
            gamePlatforms: [.nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co9ic6.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/icon_thumb/53e232bcc4a6386499454667194addd1.png",
            gameDescription: "Un jeu de réflexion malin où les règles du niveau sont écrites directement sous forme de blocs que vous pouvez pousser. Changez qui vous contrôlez, traversez les murs ou transformez la victoire en un clin d'œil en réécrivant les lois du jeu.",
            gameGenres: [.enigma],
            gameReleaseYear: 2019,
            gameStudio: "Hempuli",
            gameMood: [.challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 25,
            gameRating: 8.7
        ),
        Game(
            gameName: "Witchbrook",
            gamePlatforms: [.nintendoswitch1,.nintendoswitch2, .pc, .xboxone, .xboxseries, .ps5],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocce4.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/e46457b5edab857b5709df3398ba6702.png",
            gameDescription: "Intégrez une école de magie nichée dans une charmante ville côtière. Assistez à vos cours de sorcellerie, préparez des potions, tissez des liens avec les autres étudiants et découvrez les secrets qui entourent Mossport.",
            gameGenres: [.cozy, .simulation],
            gameReleaseYear: 2027,
            gameStudio: "Chucklefish",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 35,
            gameRating: 8.0
        ),
        Game(
            gameName: "The Sims 4",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co3h3l.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/b427426b8acd2c2e53827970f2c2f526.png",
            gameDescription: "Créez des personnages uniques, construisez la maison de vos rêves pièce par pièce et orchestrez leur quotidien. Carrières, romances, imprévus loufoques ou vie paisible : vous êtes maître de toutes leurs histoires.",
            gameGenres: [.simulation, .cozy],
            gameReleaseYear: 2014,
            gameStudio: "Maxis",
            gameMood: [.chill, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 7.0
        ),
        Game(
            gameName: "Terraria",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coaamg.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/a7b8e43297034e90611ce98d9b6efcfe.png",
            gameDescription: "Creusez, combattez, explorez et bâtissez dans un monde 2D généré aléatoirement regorgeant de biomes, de boss redoutables et d'équipements à fabriquer. Seul ou en coopération, chaque aventure évolue au fil de vos découvertes.",
            gameGenres: [.adventure, .survival, .simulation],
            gameReleaseYear: 2011,
            gameStudio: "Re-Logic",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 80,
            gameRating: 8.3
        ),
        Game(
            gameName: "Don't Starve",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1qqw.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/c5b86fa907b96e38e377ddfe82802cc6.png",
            gameDescription: "Plongez dans un univers sauvage et décalé à l'esthétique inspirée du dessin animé gothique, où la faim, la nuit et la folie guettent à chaque instant. Récoltez des ressources, fabriquez des outils et survivez face à des créatures imprévisibles.",
            gameGenres: [.survival, .adventure],
            gameReleaseYear: 2013,
            gameStudio: "Klei Entertainment",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 50,
            gameRating: 7.9
        ),
        Game(
            gameName: "Loop Hero",
            gamePlatforms: [.nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2mfy.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/28a2d6d5cd41ef32cab8e482a15fd5d7.png",
            gameDescription: "Un monde plongé dans une boucle temporelle reprend forme grâce aux cartes que vous posez autour du chemin de votre héros. Gérez votre équipement, placez monstres et structures au bon endroit et améliorez votre campement au fil des expéditions.",
            gameGenres: [.strategy, .rpg],
            gameReleaseYear: 2021,
            gameStudio: "Four Quarters",
            gameMood: [.challenge, .chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 8.2
        ),
        Game(
            gameName: "GRIS",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1qv5.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/6dda54c5192d6585a47c6fdf52414404.png",
            gameDescription: "Accompagnez une jeune fille dans un voyage poétique et contemplatif à travers un monde d'aquarelle où la couleur revient peu à peu. Sans texte ni danger punitif, l'aventure mêle plateforme douce, énigmes légères et émotion.",
            gameGenres: [.plateform, .narative],
            gameReleaseYear: 2018,
            gameStudio: "Nomada Studio",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 8.2
        ),
        Game(
            gameName: "Return to Monkey Island",
            gamePlatforms: [.ps5, .xboxseries, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co56kr.jpg",
            gameLogo: "https://cdn2.steamgriddb.com/logo_thumb/4fbb34893d933629fe7d7e31ed3d7cc0.png",
            gameDescription: "Reprenez le rôle de Guybrush Threepwood dans une nouvelle aventure pleine d'humour, de pirates et d'énigmes astucieuses. Explorez des îles familières et inédites en combinant objets, dialogues et logique.",
            gameGenres: [.enigma, .adventure],
            gameReleaseYear: 2022,
            gameStudio: "Terrible Toybox",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 25,
            gameRating: 8.7
                )
    ]

    // Insère chaque jeu créé dans le contexte SwiftData
    for game in initialGames {
        contextgame.insert(game)
    }

    // Enregistre dans Swift Data
    try? contextgame.save()
}
