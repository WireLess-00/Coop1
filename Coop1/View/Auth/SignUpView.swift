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
    @State private var showQuestionnaire = false
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Inscription")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.bg)
                    .padding(.top, 30)
                
                VStack(spacing: 14) {
                    TextField("Pseudo", text: $pseudo)
                        .padding()
                        .background(Color.gray.opacity(0.25))
                        .cornerRadius(10)
                    
                    TextField("Email", text: $mail)
                        .padding()
                        .background(Color.gray.opacity(0.25))
                        .cornerRadius(10)
                        .autocapitalization(.none)
                        .keyboardType(.emailAddress)
                    
                    SecureField("Mot de passe", text: $password)
                        .padding()
                        .background(Color.gray.opacity(0.25))
                        .cornerRadius(10)
                    
                    SecureField("Confirmer mot de passe", text: $confirmPassword)
                        .padding()
                        .background(Color.gray.opacity(0.25))
                        .cornerRadius(10)
                }
                .padding(.horizontal, 24)
                
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                }
                
                HStack(spacing: 16) {
                    Button("Annuler") {
                        dismiss()
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.darkwhite)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 12)
                    .background(Color.gray)
                    .cornerRadius(25)
                    
                    Button("S'inscrire") {
                        signUp()
                    }
                    .buttonStyle(PurpleButtonStyle())
                }
                
                Spacer()
            }
            .background(Color.darkwhite)
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.darkpurple, lineWidth: 3)
            )
            .shadow(color: Color.darkpurple.opacity(0.5), radius: 12, x: 0, y: 6)
            .padding(.horizontal, 28)
        }
        .fullScreenCover(isPresented: $showQuestionnaire) {
            QuestionnaireView()
        }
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
        
        do {
            try context.save()
            dismiss()
            showQuestionnaire = true
        } catch {
            errorMessage = "Erreur lors de l'enregistrement"
        }
    }
}

#Preview {
    SignUpView()
        .modelContainer(for: [User.self, Game.self])
}
