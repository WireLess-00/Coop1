//
//  SignUpView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct SignUpView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Query private var allUsers: [User]
    
    @State private var pseudo = ""
    @State private var mail = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var errorMessage = ""
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Inscription")
                .font(.largeTitle)
                .bold()
            
            TextField("Pseudo", text: $pseudo)
                .textFieldStyle(.roundedBorder)
            
            TextField("Email", text: $mail)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .keyboardType(.emailAddress)
            
            SecureField("Mot de passe", text: $password)
                .textFieldStyle(.roundedBorder)
            
            SecureField("Confirmer mot de passe", text: $confirmPassword)
                .textFieldStyle(.roundedBorder)
            
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
            }
            
            Button("S'inscrire") {
                signUp()
            }
            .buttonStyle(.borderedProminent)
            
            Button("Annuler") {
                dismiss()
            }
        }
        .padding()
    }
    
    private func signUp() {
        guard !pseudo.isEmpty, !mail.isEmpty, !password.isEmpty else {
            errorMessage = "Tous les champs sont obligatoires"
            return
        }
        
        if password != confirmPassword {
            errorMessage = "Les mots de passe ne correspondent pas"
            return
        }
        
        if allUsers.contains(where: { $0.userMail.lowercased() == mail.lowercased() }) {
            errorMessage = "Cet email est déjà utilisé"
            return
        }
        
        allUsers.forEach { $0.userIsConnected = false }
        
        let newUser = User(
            userMail: mail,
            userPseudo: pseudo,
            userPassword: password,
            userAvatar: "",
            userIsConnected: true,
            userGames: [],
            userFriends: [],
            userTitle: [],
            userEndorse: 0,
            userBio: ""
        )
        
        context.insert(newUser)
        try? context.save()
        //si il y a une erreur ça ne s'affiche pas alors fait plutot do {
//              try context.save()
//                   print("Utilisateur enregistré dans SwiftData")
//               } catch {
//                  errorMessage = "Erreur lors de l'enregistrement : \(error.localizedDescription)"
//                  print(error)
//                 }
        
        print("USER CREE : \(newUser.userPseudo) - \(newUser.userMail)")
        print("NOMBRE TOTAL DE USERS : \(allUsers.count)")
        
        dismiss()
    }
}

#Preview {
    SignUpView()
        .modelContainer(for: [User.self, Game.self])
}
