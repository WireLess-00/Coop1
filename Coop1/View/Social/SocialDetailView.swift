////
////  SocialDetailView.swift
////  Coop1
////
////  Created by Apprenant 102 on 30/11/2026.
////
//
//import SwiftUI
//import SwiftData
//
//struct SocialDetailView: View {
//    
//    var salon: Salon
//    
//    //bouton personnalisé de retour vers le lobby pour qu'il s'affiche a sa gauche
//    @Environment(\.dismiss) private var dismiss
//    
//    var body: some View {
//        
//        ZStack {
//            
//            Color.bg
//                .ignoresSafeArea()
//            
//            ScrollView {
//                
//                VStack (spacing: 12) {
//                    
//                    VStack (spacing: 8){
//                        
//
//                        HStack (spacing: 8){
//                            
//                            Button {
//                                dismiss()
//                            } label: {
//                                Image(systemName: "chevron.left")
//                                    .font(.title2)
//                                    .foregroundStyle(.bg)
//                            }
//
//                            //Coucou Lucie je t'ai justes mise ton image en mode Async car j'ai changer le DataGameimage en URL <3
//                            //J'ai aussi mise dans ta préview L'URL Du Jeu
//                            AsyncImage(url: salon.salonGame.gameImage) { image in
//                                image
//                                    .resizable()
//                                    .scaledToFill()
//                            } placeholder: {
//                                Image(systemName: "gamecontroller.fill")
//                                    .foregroundStyle(.darkpurple)
//                            }
//                            .frame(width: 60, height: 60)
//                            .background(Color.white)
//                            .clipped()
//                            .clipShape(Circle())
//                            
//                            VStack (alignment: .leading, spacing: 4) {
//                                
//                                Text(salon.salonGame.gameName)
//                                    .font(.headline)
//                                    .foregroundStyle(.bg)
//                                
//                                HStack (spacing: -5){
//                                    
//                                    ForEach(salon.salonUsers.prefix(3), id: \.userId) { user in
//                                        
//                                        Group {
//                                            
//                                            if user.userAvatar.hasPrefix("http") {
//                                                
//                                                AsyncImage(url: URL(string: user.userAvatar)) { image in
//                                                    image
//                                                        .resizable()
//                                                        .scaledToFill()
//                                                } placeholder: {
//                                                    
//                                                    Image(systemName: "person.fill")
//                                                    
//                                                }
//                                                
//                                            } else {
//                                                
//                                                Image(user.userAvatar)
//                                                    .resizable()
//                                                    .scaledToFill()
//                                                
//                                            }
//                                        }//fin de mon group
//                                        
//                                    }//fin de mon foreach
//                                    .frame(width: 30, height: 30)
//                                    .clipShape(Circle())
//                                    .overlay(Circle().stroke(Color.bg, lineWidth: 2))
//                                    
//                                }
//                                
////                                if salon.salonUsers.count > 3 {
////                                    
////                                    Text("+\(salon.salonUsers.count - 3)")
////                                        .font(.system(size: 11, weight: .bold))
////                                        .foregroundStyle(.darkwhite)
////                                        .frame(width: 30, height: 30)
////                                        .background(Color.darkpurple)
////                                        .clipShape(Circle())
////                                        .overlay {
////                                            Circle()
////                                                .stroke(Color.darkwhite, lineWidth: 2)
////                                        }
////                                }
//                                
//                            }
//                            
//                            Spacer()
//                            
//                            VStack (alignment: .trailing, spacing: 8) {
//                                
//                                Text(salon.isOpen ? "Ouvert" : "Fermé")
//                                    .font(.caption2)
//                                    .padding(.horizontal, 8)
//                                    .background(salon.isOpen ? Color.green.opacity(0.25) : Color.red.opacity(0.25))
//                                    .clipShape(Capsule())
//                                
//                                Text(salon.salonMood)
//                                    .font(.caption)
//                                    .foregroundStyle(.darkpurple)
//                                    
//                                
//                            }
//                        }
//                    }//fin de mon entete
//                    
//                }//fin de ma vstack
//                .padding()
//                .background(Color.darkwhite)
//                .clipShape(RoundedRectangle(cornerRadius:32))
//                .shadow(color: .darkpurple, radius: 8, y: 5)
//                
//            }//fin de ma scrollview
//            .toolbar(.hidden, for: .navigationBar)
//            //cacher le retour auto fait avec la navstack
//            
//        }//fin de ma zstack
//
//    }
//}

/* #Preview {
    let jeuTest = Game(
        gameName: "Minecraft",
        gamePlatforms: [.pc],
        gameImage: "https://images.igdb.com/igdb/image/upload/t_cover_big/co8fu7.jpg",
        gameLogo: "",
        gameDescription: "Jeu de construction",
        gameGenres: [.adventure],
        gameReleaseYear: 2011,
        gameStudio: "Mojang",
        gameMood: [.chill],
        gameMultiOrSolo: [.multi],
        gameEstimatedTime: 60,
        gameRating: 10
    )

    let lulu = User(
        userMail: "lulu@mail.com",
        userPseudo: "Lulubellule",
        userPassword: "1234",
        userAvatar: "avatar",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill !"
    )

    let salonTest = Salon(
        salonName: "Soirée Minecraft",
        salonLanguage: "Français",
        salonMood: "Chill",
        salonMaxPlayers: 5,
        salonUsers: [lulu],
        salonGame: jeuTest
    )

    return SocialDetailView(salon: salonTest)
}*/

