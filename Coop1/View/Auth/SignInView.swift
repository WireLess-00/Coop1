//
//  SignInView.swift
//  Coop1
//
//  Created by Apprenant 102 on 30/11/2026.
//

import SwiftUI
import SwiftData

struct SignInView: View {
    @Environment(\.modelContext) private var context
    @Query private var allUsers: [User]
    
    @State private var mail = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var showSignUp = false
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Connexion")
                .font(.largeTitle)
                .bold()
            
            TextField("Email", text: $mail)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .keyboardType(.emailAddress)
            
            SecureField("Mot de passe", text: $password)
                .textFieldStyle(.roundedBorder)
            
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
            }
            
            Button("Se connecter") {
                signIn()
            }
            .buttonStyle(.borderedProminent)
            
            Button("Pas de compte ? S'inscrire") {
                showSignUp = true
            }
            .foregroundColor(.blue)
            
            Button("Afficher les users") {
                for user in allUsers {
                    print(user.userPseudo, user.userMail, user.userPassword)
                }
            }
            .foregroundColor(.gray)
            .font(.caption)
        }
        .padding()
        .sheet(isPresented: $showSignUp) {
            SignUpView()
        }
    }
    
    private func signIn() {
        guard !mail.isEmpty, !password.isEmpty else {
            errorMessage = "Email et mot de passe requis"
            return
        }
        
        allUsers.forEach { $0.userIsConnected = false }
        //attention ici ça veut dire que si qqn entre un mauvais mot de passe tout le monde est deco
        
        if let user = allUsers.first(where: {
            $0.userMail.lowercased() == mail.lowercased() &&
            $0.userPassword == password
        }) {
            user.userIsConnected = true
            errorMessage = ""
            print("CONNEXION REUSSIE : \(user.userPseudo)")
        } else {
            errorMessage = "Email ou mot de passe incorrect"
            print("ECHEC. Users dans la BDD : \(allUsers.map { $0.userMail })")
        }
        
        try? context.save()
    }
}

#Preview {
    SignInView()
        .modelContainer(for: [User.self, Game.self])
}

#Preview {
    SignInView()
        .modelContainer(for: User.self)
}

#Preview {
    SignInView()
}
