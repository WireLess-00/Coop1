<p align="center">
  <img src="https://raw.githubusercontent.com/WireLess-00/Coop1/482522736bbc12fd0d4c8354592eedcb9c40c19a/Coop1/Resources/Assets.xcassets/SplashLogo.imageset/SplashLogo%403x.png" alt="Logo de Coop1" width="180" />
</p>

# Coop1 

Application conçue en équipe dans le cadre de l’Apple Extended Program.

## À propos du projet

Nous avons développé **Coop1** à quatre (Team : Le Whoop), avec l’envie de créer une application utile, fluide et agréable à utiliser au quotidien. L’idée est née autour de **l’univers des jeux (jeux de société et jeux vidéo)**, de la convivialité et de la rencontre entre joueurs.

## La problématique

En travaillant sur notre concept, on est partis d’un constat simple : malgré l’abondance de jeux (+7 000 jeux de société/an, +19 000 jeux Steam/an) et le fort désir de jouer ensemble, **plus de 76 %** des répondants à notre enquête ont déjà eu du mal à trouver des partenaires de jeu, **plus de 78 %** ont déjà arrêté de jouer à cause d’une mauvaise ambiance, et les **comportements toxiques** (discriminations, sexisme, harcèlement) nuisent au plaisir de jouer.

Notre objectif a donc été de **faciliter le choix d’un jeu adapté et la rencontre de partenaires de jeu compatibles de manière rapide, sécurisée, instantanée et bienveillante**.

## Fonctionnalités principales

- **Hub & Nouveautés** : consulter les actualités et sorties de jeux.
- **Bibliothèques** : Accéder à une base de données de jeux pour découvrir des fiches détaillées ou ajouter des titres à sa liste personnelle.
- **Recommandation sur-mesure** : répondre rapidement selon son mood (*Chill*, *Défi*, *Fun*, *Immersion*), le format (*Solo*, *Multijoueur*), la plateforme (*PC*, *Console*), le temps disponible et jusqu’à 3 ambiances (*Aventure/Action*, *Stratégie*, *RPG*, *Cozy*, *Plateforme*, *Horreur*).
- **Salons par affinités** : rejoindre ou créer des salons filtrés par jeu, langue, ambiance (*Chill*, *Compétitif*, *Débutant*, *Fun*) et places disponibles pour favoriser une entente saine.
- **Système de recommandations :** Système de recommandations et de signalement pour favoriser la bienveillance et la sécurité des joueurs.
- **Suivi des amis, trophées & profil** : voir l’activité des amis en jeu, suivre ses trophées récents et accéder à son profil.

## Aperçu & Présentation

Les supports du projet sont accessibles via les liens ou fichiers ci-dessous :

- **Maquette du projet :** `[Lien Figma]`
- **Présentation du projet :** `[Lien WHOOP Project Jeux.pdf]`
- **Vidéo de l'application :** `[Lien de démonstration]`
- **Réponses de notre questionnaire sur le Jeux (55 répondants) :** `[Lien questionnaire]`

## Stack & Outils utilisés

- **Langage / Framework :** Swift, SwiftUI, UPhotosUI, SwiftData, Foundation
- **API :** Nous avons fait le choix de ne pas utiliser d'API car aucune ne correspondait aux besoins d'informations dont nous avions besoin.
- **Outils :** Xcode, Git, Figma, GoogleForms, Notion, Canva, Keynote

## Installation & Lancement

1. Cloner le dépôt :

bash
git clone [url-du-repo]

2. Ouvrir le projet dans Xcode
3. Sélectionner dans le simulateur un appareil iOS
4. Lancer le projet (Cmd + R)

## L'équipe (Le Whoop)

- 🟢 **Audrey** — A pris en charge la recommandation sur-mesure, a aidé à structurer l'organisation générale du projet et le workflow Git (par feature), et a conçu le logo de l'application.
- 🔴 **Marjorie** — A développé les parties Hub & Nouveautés et Bibliothèques, monté la base de données complète sur les jeux, et participé à l'organisation de l'équipe ainsi qu'au design de la présentation.
- 🟡 **Lucie** — A travaillé sur les salons par affinités et la système de recommandation, et mis en place une base de données d'utilisateurs pour rendre la démo vivante devant le jury.
- 🔵 **Ben** — S'est occupé de la connexion / inscription ainsi que du profil et de sa modification.

## Et pour la V2 ?

- **Création de notre propre API :** Pour répondre à tous nos besoins en termes d'informations sur les jeux.
- **Liaison de compte par l'utilisateur :** Proposition de relier son identifiant Steam / Xbox / PSN (et d'accepter le partage de statut).
- **Utilisation d'API :** Pour avoir accès réellement à l'activité des amis en temps réel : Discord API, Steam Web API, psn-api, OpenXBL…
- **Intégration d'un chat en temps réel :** Intégrer un vrai chat en temps réel entre joueurs via des connexions WebSocket ou un service temps réel dédié.
- **Modération du chat :** Mettre en place un système de modération des messages efficace.
- **Exclusion de comptes :** Mettre en place le bannissement des comptes ayant reçu trop de signalements.
- **Ajout d'un bouton dans le sélecteur de jeux :** Ajouter un bouton « Surprenez-moi » basé sur les critères de préférences de l'utilisateur.
