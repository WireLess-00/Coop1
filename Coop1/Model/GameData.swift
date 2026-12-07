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
    var gameRating : Int
    
    init(gameId: UUID = UUID(), gameName: String, gamePlatforms: [Platform], gameImage: String, gameLogo: String, gameDescription: String, gameGenres: [Genre], gameReleaseYear: Int, gameStudio: String, gameMood: [Mood], gameMultiOrSolo: [PlayMode], gameEstimatedTime: Int, gameRating: Int) {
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

// Fonction pour ajouter nos jeux de base dans la base de données SwiftData
func addGames(contextgame: ModelContext) {
    // On va chercher tous les jeux déjà enregistrés dans SwiftData, si pas trouvé, rend un tab vide
    let existingGames = (try? contextgame.fetch(FetchDescriptor<Game>())) ?? []
    // Si la liste n'est pas vide, ça veut dire que les jeux sont déjà là : on s'arrête pour éviter les doublons
    if !existingGames.isEmpty {
        return
    }

    // Liste 50 jeux
    let initialGames: [Game] = [
        Game(
            gameName: "GTA6",
            gamePlatforms: [.ps5, .xboxseries],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocv1v.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6w51.jpg",
            gameDescription: "Explorez l'État ensoleillé de Leonida et les rues vibrantes de Vice City dans un monde ouvert plus vivant que jamais. Entre braquages audacieux, courses-poursuites effrénées et liberté totale, tracez votre propre chemin dans la ville.",
            gameGenres: [.adventure],
            gameReleaseYear: 2026,
            gameStudio: "Rockstar Games",
            gameMood: [.immersive, .fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 10
        ),
        Game(
            gameName: "Baldur's Gate 3",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co670h.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3n2t.jpg",
            gameDescription: "Rassemblez votre groupe d'aventuriers dans les Royaumes Oubliés et vivez une épopée RPG d'une liberté rare. Chaque dialogue, jet de dé et combat tactique ouvre des possibilités inattendues, en solo comme en coopération.",
            gameGenres: [.rpg, .narative],
            gameReleaseYear: 2023,
            gameStudio: "Larian Studios",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 9
        ),
        Game(
            gameName: "Zelda: Tears of the Kingdom",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co5vmg.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3m45.jpg",
            gameDescription: "Explorez les terres d'Hyrule, les îles flottant dans les cieux et les mystérieuses profondeurs souterraines. Grâce à vos nouveaux pouvoirs, assemblez vos propres véhicules et trouvez des solutions créatives à chaque obstacle.",
            gameGenres: [.adventure, .enigma],
            gameReleaseYear: 2023,
            gameStudio: "Nintendo",
            gameMood: [.immersive, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 90,
            gameRating: 9
        ),
        Game(
            gameName: "Red Dead Redemption 2",
            gamePlatforms: [.ps4, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1q1f.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/l0kjrldascktx2kzqhbi.jpg",
            gameDescription: "Vivez la fin de l'ère des hors-la-loi dans l'Amérique de 1899 aux côtés d'Arthur Morgan et de la bande de Van der Linde. Entre chevauchées grandioses, braquages et rencontres mémorables, chaque détail rend ce monde saisissant.",
            gameGenres: [.adventure, .narative],
            gameReleaseYear: 2018,
            gameStudio: "Rockstar Games",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 9
        ),
        Game(
            gameName: "Stardew Valley",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coa93h.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar4yuh.jpg",
            gameDescription: "Quittez le tumulte de la ville pour reprendre la vieille ferme de votre grand-père. Cultivez vos champs au fil des saisons, explorez de mystérieuses grottes, liez-vous d'amitié avec les habitants et construisez votre petite vie idéale, seul ou en coop.",
            gameGenres: [.cozy, .rpg, .simulation],
            gameReleaseYear: 2016,
            gameStudio: "ConcernedApe",
            gameMood: [.chill, .fun, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 9
        ),
        Game(
            gameName: "Rocket League",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocyri.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar5u6f.jpg",
            gameDescription: "Prenez le volant de voitures équipées de propulseurs pour disputer des matchs de football complètement déjantés. Facile à prendre en main mais redoutable à maîtriser, chaque partie réserve son lot d'arrêts spectaculaires et de buts aériens.",
            gameGenres: [.partygame, .sport],
            gameReleaseYear: 2015,
            gameStudio: "Psyonix",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 20,
            gameRating: 9
        ),
        Game(
            gameName: "Hades",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cob9kr.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar17ut.jpg",
            gameDescription: "Incarnez Zagreus, prince des Enfers, bien décidé à s'échapper du royaume de son père grâce aux bénédictions des dieux de l'Olympe. Chaque tentative vous rend plus fort, dévoile de nouveaux dialogues et renouvelle votre style de combat.",
            gameGenres: [.rpg, .adventure],
            gameReleaseYear: 2020,
            gameStudio: "Supergiant Games",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 9
        ),
        Game(
            gameName: "Outer Wilds",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co65ac.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3nua.jpg",
            gameDescription: "Embarquez à bord de votre petit vaisseau spatial pour explorer un système solaire piégé dans une boucle temporelle de 22 minutes. À chaque cycle, votre curiosité et vos découvertes sont vos seules armes pour percer les mystères d'une ancienne civilisation.",
            gameGenres: [.enigma, .narative],
            gameReleaseYear: 2019,
            gameStudio: "Mobius Digital",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 45,
            gameRating: 9
        ),
        Game(
            gameName: "Expedition 33",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co9gam.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3nmf.jpg",
            gameDescription: "Menez l'Expédition 33 dans un monde poétique inspiré de la Belle Époque pour arrêter la Peintresse avant qu'elle ne frappe à nouveau. Un RPG au tour par tour modernisé par des esquives et parades en temps réel au cœur d'une histoire poignante.",
            gameGenres: [.rpg, .narative],
            gameReleaseYear: 2025,
            gameStudio: "Sandfall Interactive",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 9
        ),
        Game(
            gameName: "Animal Crossing: New Horizons",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co3wls.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6rw.jpg",
            gameDescription: "Installez-vous sur une île déserte et façonnez-la selon vos envies au rythme des vraies saisons. Pêchez, chassez les insectes, décorez votre maison et accueillez des voisins attachants dans une ambiance douce et relaxante.",
            gameGenres: [.cozy, .simulation],
            gameReleaseYear: 2020,
            gameStudio: "Nintendo",
            gameMood: [.chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 9
        ),
        Game(
            gameName: "Forza 5",
            gamePlatforms: [.xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co3ofx.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar4tba.jpg",
            gameDescription: "Prenez le volant de centaines de bolides d'exception à travers les déserts, jungles et plages du Mexique. Que vous aimiez les courses endiablées ou la balade libre entre amis, le festival Horizon vous offre un terrain de jeu immense.",
            gameGenres: [.sport, .simulation],
            gameReleaseYear: 2021,
            gameStudio: "Playground Games",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 9
        ),
        Game(
            gameName: "Valheim",
            gamePlatforms: [.xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocygu.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6ovb.jpg",
            gameDescription: "Échoué dans un purgatoire viking sauvage, coupez du bois, forgez vos armes et bâtissez votre campement pour affronter des créatures mythologiques. Partez naviguer vers de nouvelles terres seul ou avec votre clan en coopération.",
            gameGenres: [.survival, .adventure, .simulation],
            gameReleaseYear: 2021,
            gameStudio: "Iron Gate Studio",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 9
        ),
        Game(
            gameName: "Celeste",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cob9dh.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6pwd.jpg",
            gameDescription: "Aidez Madeline à gravir le mont Céleste en enchaînant sauts millimétrés et ruées aériennes dans des niveaux exigeants mais ultra-fluides. Derrière ce défi de plateforme se cache une histoire touchante sur le dépassement de soi.",
            gameGenres: [.plateform],
            gameReleaseYear: 2018,
            gameStudio: "Maddy Makes Games",
            gameMood: [.challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 9
        ),
        Game(
            gameName: "Super Mario Bros. Wonder",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6nnl.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar2dcn.jpg",
            gameDescription: "Parcourez le Royaume des Fleurs avec Mario et ses amis dans une aventure pleine de surprises. Touchez une fleur prodige pour voir les tuyaux prendre vie, le décor basculer et les niveaux se transformer sous vos yeux.",
            gameGenres: [.plateform, .partygame],
            gameReleaseYear: 2023,
            gameStudio: "Nintendo",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 9
        ),
        Game(
            gameName: "Spiritfarer",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2fe7.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar5qd.jpg",
            gameDescription: "Devenez la passeuse d'âmes et naviguez sur une mer paisible à bord d'un bateau que vous agrandissez et décorez. Cuisinez, cultivez et prenez soin de vos passagers esprits avant de leur dire adieu dans une aventure pleine de tendresse.",
            gameGenres: [.cozy, .narative],
            gameReleaseYear: 2020,
            gameStudio: "Thunder Lotus Games",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 60,
            gameRating: 9
        ),
        Game(
            gameName: "Alien: Isolation",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co84mu.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar1z72.jpg",
            gameDescription: "Piégé à bord d'une station spatiale à l'abandon, tentez de survivre face à un xénomorphe imprévisible qui réagit au moindre bruit. Sans armes capables de l'arrêter, la discrétion et votre détecteur de mouvements sont vos seuls alliés.",
            gameGenres: [.horror, .survival],
            gameReleaseYear: 2014,
            gameStudio: "Creative Assembly",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 9
        ),
        Game(
            gameName: "The Talos Principle 2",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6jbl.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar2bqa.jpg",
            gameDescription: "Dans un monde peuplé de robots héritiers de l'humanité, explorez une île mystérieuse parsemée d'énigmes architecturales. Entre lasers, manipulateurs de gravité et questions philosophiques, chaque puzzle invite à réfléchir autrement.",
            gameGenres: [.enigma, .narative],
            gameReleaseYear: 2023,
            gameStudio: "Croteam",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 9
        ),
        Game(
            gameName: "Minecraft",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8fu7.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar4nm5.jpg",
            gameDescription: "Plongez dans un monde infini fait de blocs où votre imagination est la seule limite. Récoltez des ressources pour survivre à la nuit, bâtissez des constructions monumentales et partez explorer des cavernes et dimensions mystérieuses avec vos amis.",
            gameGenres: [.adventure, .simulation, .survival],
            gameReleaseYear: 2011,
            gameStudio: "Mojang Studios",
            gameMood: [.fun, .chill],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 8
        ),
        Game(
            gameName: "League Of Legends",
            gamePlatforms: [.pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coc99o.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar57t1.jpg",
            gameDescription: "Rejoignez la Faille de l'invocateur dans ce jeu de stratégie compétitif en équipe où deux camps s'affrontent pour détruire le Nexus adverse. Avec plus de 160 champions aux styles uniques, chaque partie demande réflexion, réflexes et esprit d'équipe.",
            gameGenres: [.strategy],
            gameReleaseYear: 2009,
            gameStudio: "Riot Games",
            gameMood: [.challenge],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 40,
            gameRating: 8
        ),
        Game(
            gameName: "Apex Legends",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/codd3d.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar4p99.jpg",
            gameDescription: "Atterrissez en escouade de trois dans une arène dynamique où seules les équipes les plus soudées survivent. Combinez les compétences de votre Légende à une mobilité ultra-fluide pour surprendre vos adversaires jusqu'au dernier cercle.",
            gameGenres: [.fps],
            gameReleaseYear: 2019,
            gameStudio: "Respawn Entertainment",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 30,
            gameRating: 8
        ),
        Game(
            gameName: "Elden Ring",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co95gk.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3njx.jpg",
            gameDescription: "Explorez librement l'Entre-terre, un vaste royaume de dark fantasy rempli de secrets, de donjons cachés et de créatures colossales. Chaque victoire face à un boss redoutable procure un sentiment d'accomplissement unique.",
            gameGenres: [.rpg, .adventure],
            gameReleaseYear: 2022,
            gameStudio: "FromSoftware",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 8
        ),
        Game(
            gameName: "Life is Strange",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co1r7p.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar69kt.jpg",
            gameDescription: "De retour dans sa ville natale, Max découvre qu'elle peut remonter le temps sur quelques instants. Utilisez ce pouvoir pour enquêter sur une disparition troublante et mesurer l'impact de chaque choix sur vos proches.",
            gameGenres: [.narative, .enigma],
            gameReleaseYear: 2015,
            gameStudio: "Dontnod Entertainment",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 8
        ),
        Game(
            gameName: "Firewatch",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cob1ts.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3nto.jpg",
            gameDescription: "Passez un été isolé dans une tour de guet au cœur des forêts sauvages du Wyoming, avec pour seul lien humain la voix de votre superviseure au talkie-walkie. Une enquête intimiste et pleine de suspense où chaque dialogue compte.",
            gameGenres: [.narative, .adventure],
            gameReleaseYear: 2016,
            gameStudio: "Campo Santo",
            gameMood: [.immersive, .chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 45,
            gameRating: 8
        ),
        Game(
            gameName: "Detroit: Become Human",
            gamePlatforms: [.ps4, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocot9.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar4na7.jpg",
            gameDescription: "Dans un futur proche où les androïdes servent les humains, incarnez trois personnages pris dans une révolution naissante. Vos décisions sous pression transforment radicalement le destin de chacun et la fin de l'histoire.",
            gameGenres: [.narative],
            gameReleaseYear: 2018,
            gameStudio: "Quantic Dream",
            gameMood: [.immersive],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 8
        ),
        Game(
            gameName: "Civilization VI",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coaaqr.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar66f.jpg",
            gameDescription: "Fondez votre première ville à l'âge de pierre et guidez votre civilisation jusqu'à la conquête spatiale. Diplomatie, culture, science ou guerre : à vous de bâtir un empire capable de résister à l'épreuve du temps.",
            gameGenres: [.strategy],
            gameReleaseYear: 2016,
            gameStudio: "Firaxis Games",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 90,
            gameRating: 8
        ),
        Game(
            gameName: "Into the Breach",
            gamePlatforms: [.nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2r95.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar5b9q.jpg",
            gameDescription: "Prenez le contrôle de puissants mechas venus du futur pour protéger les dernières villes humaines face à des créatures souterraines. Chaque tour est un véritable casse-tête tactique où vous connaissez à l'avance les intentions de l'ennemi.",
            gameGenres: [.strategy, .enigma],
            gameReleaseYear: 2018,
            gameStudio: "Subset Games",
            gameMood: [.challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 8
        ),
        Game(
            gameName: "Age of Empires IV",
            gamePlatforms: [.xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co39tg.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar7s2.jpg",
            gameDescription: "Revivez les grandes batailles du Moyen Âge en gérant vos ressources, vos remparts et vos armées en temps réel. Que vous aimiez les campagnes historiques ou les duels stratégiques en ligne, chaque partie met votre sens tactique à l'épreuve.",
            gameGenres: [.strategy],
            gameReleaseYear: 2021,
            gameStudio: "Relic Entertainment",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 60,
            gameRating: 8
        ),
        Game(
            gameName: "Phasmophobia",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coamcz.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar5wr6.jpg",
            gameDescription: "Entrez dans des maisons hantées en équipe avec des détecteurs, caméras et thermomètres pour identifier l'entité qui s'y cache. Gardez votre sang-froid quand les lumières clignotent et que le fantôme passe à l'attaque.",
            gameGenres: [.horror],
            gameReleaseYear: 2020,
            gameStudio: "Kinetic Games",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 45,
            gameRating: 7
        ),
        Game(
            gameName: "EA Sports FC 25",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coa755.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar3115.jpg",
            gameDescription: "Vivez toute l'intensité du football mondial en solo, en carrière ou en matchs rapides entre amis. Construisez votre club de rêve ou disputez des rencontres nerveuses en 5 contre 5 dans le mode Rush.",
            gameGenres: [.sport],
            gameReleaseYear: 2024,
            gameStudio: "EA Sports",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 30,
            gameRating: 7
        ),
        Game(
            gameName: "NBA 2K25",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8te0.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar30rv.jpg",
            gameDescription: "Entrez sur le parquet et imposez votre style de jeu, de la création de votre propre joueur jusqu'aux plus grandes finales. Affrontez vos amis en local ou défiez la communauté en ligne dans une ambiance de stade survoltée.",
            gameGenres: [.sport],
            gameReleaseYear: 2024,
            gameStudio: "Visual Concepts",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 35,
            gameRating: 7
        ),
        Game(
            gameName: "Cities: Skylines II",
            gamePlatforms: [.ps5, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coaasz.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar28xe.jpg",
            gameDescription: "Partez d'un simple terrain vierge pour bâtir une métropole moderne et vivante. Tracez vos axes routiers, gérez les transports, l'économie et les besoins de milliers d'habitants qui évoluent en temps réel.",
            gameGenres: [.simulation, .strategy],
            gameReleaseYear: 2023,
            gameStudio: "Colossal Order",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 7
        ),
        Game(
            gameName: "Call of Duty MW3",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co7ctx.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6bnf.jpg",
            gameDescription: "Plongez au cœur d'opérations militaires intenses avec une campagne rythmée et un multijoueur nerveux sur des cartes emblématiques. Personnalisez votre arsenal et testez vos réflexes dans des modes compétitifs ou en coopération face aux zombies.",
            gameGenres: [.fps],
            gameReleaseYear: 2023,
            gameStudio: "Sledgehammer Games",
            gameMood: [.challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 35,
            gameRating: 6
        ),
        Game(
            gameName: "The Forest",
            gamePlatforms: [.ps4, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2ld1.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/arann.jpg",
            gameDescription: "Rescapé d'un crash d'avion sur une péninsule sauvage, coupez des arbres, allumez un feu et bâtissez un abri avant la tombée de la nuit. Explorez un réseau de grottes inquiétantes pour survivre et retrouver votre fils disparu.",
            gameGenres: [.survival, .horror],
            gameReleaseYear: 2018,
            gameStudio: "Endnight Games",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 60,
            gameRating: 6
        ),
        Game(
            gameName: "Overwatch 2",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co84ii.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar2ggy.jpg",
            gameDescription: "Affrontez l'équipe adverse dans des parties nerveuses en 5 contre 5 où chaque héros possède ses propres pouvoirs. Choisissez votre rôle, coordonnez vos capacités ultimes avec vos alliés et renversez le cours du match en quelques secondes.",
            gameGenres: [.fps],
            gameReleaseYear: 2022,
            gameStudio: "Blizzard Entertainment",
            gameMood: [.challenge, .fun],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 45,
            gameRating: 7
        ),
        Game(
            gameName: "The Witcher 3",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co7zoz.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6ijr.jpg",
            gameDescription: "Incarnez Geralt de Riv, un chasseur de monstres professionnel lancé à la recherche de sa fille adoptive dans un monde ravagé par la guerre. Chaque contrat et chaque décision morale façonnent une aventure mature, riche et inoubliable.",
            gameGenres: [.rpg, .narative],
            gameReleaseYear: 2015,
            gameStudio: "CD Projekt Red",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 90,
            gameRating: 9
        ),
        Game(
            gameName: "Hollow Knight",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocpbl.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar584b.jpg",
            gameDescription: "Descendez dans les profondeurs d'Hallownest, un royaume d'insectes oublié aussi beau que mystérieux. Débloquez de nouvelles capacités, affrontez des boss mémorables et tracez votre propre route dans un monde interconnecté.",
            gameGenres: [.plateform, .adventure],
            gameReleaseYear: 2017,
            gameStudio: "Team Cherry",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 9
        ),
        Game(
            gameName: "Resident Evil 4",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2wn5.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar1xhu.jpg",
            gameDescription: "Envoyé dans un village isolé d'Europe pour secourir la fille du président, Leon S. Kennedy fait face à une menace terrifiante. Gérez vos munitions avec soin et survivez à des affrontements haletants dans une ambiance oppressante.",
            gameGenres: [.horror, .adventure],
            gameReleaseYear: 2023,
            gameStudio: "Capcom",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 9
        ),
        Game(
            gameName: "Portal 2",
            gamePlatforms: [.xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/coaanx.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar1ijd.jpg",
            gameDescription: "Utilisez un pistolet capable de créer deux portails reliés entre eux pour résoudre des salles de test toujours plus ingénieuses. Porté par un humour irrésistible et un mode coopération brillant, c'est un incontournable du jeu de réflexion.",
            gameGenres: [.enigma],
            gameReleaseYear: 2011,
            gameStudio: "Valve",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 45,
            gameRating: 9
        ),
        Game(
            gameName: "Mario Kart 8 Deluxe",
            gamePlatforms: [.nintendoswitch1],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co5ydc.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar4kb.jpg",
            gameDescription: "Foncez à toute allure sur des circuits pleins de virages anti-gravité, d'objets imprévisibles et de raccourcis cachés. Le jeu parfait pour des soirées conviviales où une simple carapace bleue peut tout relancer.",
            gameGenres: [.partygame, .sport],
            gameReleaseYear: 2017,
            gameStudio: "Nintendo",
            gameMood: [.fun],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 25,
            gameRating: 9
        ),
        Game(
            gameName: "No Man's Sky",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co9c2w.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/s81kuicumnoogbv7pmel.jpg",
            gameDescription: "Décollez sans chargement d'une planète à l'autre dans un univers infini rempli de mondes inexplorés. Récoltez des ressources pour survivre aux climats hostiles, construisez votre base et améliorez votre vaisseau.",
            gameGenres: [.survival, .adventure, .simulation],
            gameReleaseYear: 2016,
            gameStudio: "Hello Games",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 60,
            gameRating: 7
        ),
        Game(
            gameName: "Subnautica",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2x8n.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar150d.jpg",
            gameDescription: "Seul survivant d'un crash sur une planète recouverte d'océans, plongez explorer des récifs lumineux et des abysses inquiétants. Gérez votre oxygène, construisez votre base sous-marine et percez le mystère de ce monde marin.",
            gameGenres: [.survival, .adventure, .horror],
            gameReleaseYear: 2018,
            gameStudio: "Unknown Worlds",
            gameMood: [.immersive, .challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 8
        ),
        Game(
            gameName: "Fall Guys",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6byb.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar28rn.jpg",
            gameDescription: "Lancez-vous dans une course d'obstacles géante et colorée où des dizaines de joueurs s'entrechoquent pour franchir la ligne d'arrivée. Des manches rapides, pleines de chutes improbables et de fous rires garantis.",
            gameGenres: [.partygame, .plateform],
            gameReleaseYear: 2020,
            gameStudio: "Mediatonic",
            gameMood: [.fun],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 20,
            gameRating: 7
        ),
        Game(
            gameName: "Overcooked! All You Can Eat",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co4969.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar1thv.jpg",
            gameDescription: "Enfilez votre tablier et préparez un maximum de plats dans des cuisines complètement improbables qui bougent ou s'enflamment. Répartissez les tâches en équipe sous la pression du chrono pour éviter le chaos total en cuisine.",
            gameGenres: [.partygame, .simulation],
            gameReleaseYear: 2020,
            gameStudio: "Ghost Town Games",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 25,
            gameRating: 8
        ),
        Game(
            gameName: "Destiny 2",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co9v5i.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6gei.jpg",
            gameDescription: "Devenez un Gardien doté de pouvoirs cosmiques et défendez la dernière cité humaine à travers le système solaire. Enchaînez les missions scénarisées, récupérez des équipements exotiques et relevez des raids exigeants en équipe.",
            gameGenres: [.fps, .adventure],
            gameReleaseYear: 2017,
            gameStudio: "Bungie",
            gameMood: [.challenge, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 60,
            gameRating: 8
        ),
        Game(
            gameName: "Kingdom Hearts",
            gamePlatforms: [.ps4, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8dgh.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/bjl4yh08sdibzxztmdla.jpg",
            gameDescription: "Armé de la Keyblade, voyagez d'un monde Disney à l'autre aux côtés de Donald et Dingo pour retrouver vos amis disparus. Une aventure pleine de magie, de nostalgie et de combats dynamiques contre les Sans-cœur.",
            gameGenres: [.rpg, .adventure],
            gameReleaseYear: 2002,
            gameStudio: "Square Enix",
            gameMood: [.immersive, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 8
        ),
        Game(
            gameName: "Team Fortress 2",
            gamePlatforms: [.pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co6qlk.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/arf06.jpg",
            gameDescription: "Choisissez parmi neuf mercenaires au caractère bien trempé et plongez dans des affrontements multijoueur pleins d'humour. Entre stratégie d'équipe, déplacements spectaculaires et ambiance cartoon indémodable, aucune partie ne se ressemble.",
            gameGenres: [.fps, .partygame],
            gameReleaseYear: 2007,
            gameStudio: "Valve",
            gameMood: [.fun, .challenge],
            gameMultiOrSolo: [.multi],
            gameEstimatedTime: 30,
            gameRating: 8
        ),
        Game(
            gameName: "Unpacking",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .nintendoswitch1, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co2879.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar1doa.jpg",
            gameDescription: "Sortez des cartons les affaires d'une vie et trouvez la place idéale pour chaque objet au fil des déménagements. Sans chrono ni score, ce jeu zen raconte une histoire intime et touchante simplement à travers les objets du quotidien.",
            gameGenres: [.cozy, .enigma],
            gameReleaseYear: 2021,
            gameStudio: "Witch Beam",
            gameMood: [.chill],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 8
        ),
        Game(
            gameName: "Baba Is You",
            gamePlatforms: [.nintendoswitch1, .pc, .mobile],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co9ic6.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar9ra.jpg",
            gameDescription: "Un jeu de réflexion malin où les règles du niveau sont écrites directement sous forme de blocs que vous pouvez pousser. Changez qui vous contrôlez, traversez les murs ou transformez la victoire en un clin d'œil en réécrivant les lois du jeu.",
            gameGenres: [.enigma],
            gameReleaseYear: 2019,
            gameStudio: "Hempuli",
            gameMood: [.challenge],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 30,
            gameRating: 8
        ),
        Game(
            gameName: "Witchbrook",
            gamePlatforms: [.nintendoswitch1, .pc, .xboxone],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/cocce4.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar6l8f.jpg",
            gameDescription: "Intégrez une école de magie nichée dans une charmante ville côtière. Assistez à vos cours de sorcellerie, préparez des potions, tissez des liens avec les autres étudiants et découvrez les secrets qui entourent Mossport.",
            gameGenres: [.cozy, .simulation],
            gameReleaseYear: 2025,
            gameStudio: "Chucklefish",
            gameMood: [.chill, .immersive],
            gameMultiOrSolo: [.solo, .multi],
            gameEstimatedTime: 45,
            gameRating: 7
        ),
        Game(
            gameName: "The Sims 4",
            gamePlatforms: [.ps5, .ps4, .xboxseries, .xboxone, .pc],
            gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co3h3l.jpg",
            gameLogo: "https://images.igdb.com/igdb/image/upload/t_1080p/ar74f0.jpg",
            gameDescription: "Créez des personnages uniques, construisez la maison de vos rêves pièce par pièce et orchestrez leur quotidien. Carrières, romances, imprévus loufoques ou vie paisible : vous êtes maître de toutes leurs histoires.",
            gameGenres: [.simulation, .cozy],
            gameReleaseYear: 2014,
            gameStudio: "Maxis",
            gameMood: [.chill, .fun],
            gameMultiOrSolo: [.solo],
            gameEstimatedTime: 60,
            gameRating: 7
        )
    ]

    // Insère chaque jeu créé dans le contexte SwiftData
    for game in initialGames {
        contextgame.insert(game)
    }

    // Enregistre dans Swift Data
    try? contextgame.save()
}
