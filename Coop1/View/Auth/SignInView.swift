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
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                VStack(spacing: 20) {
                    Text("Se connecter")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.black)
                        .padding(.top, 24)
                    
                    VStack(spacing: 14) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Identifiants")
                                .font(.system(size: 14))
                                .foregroundColor(.black.opacity(0.6))
                            
                            TextField(
                                "",
                                text: $mail,
                                prompt: Text("adresse mail/téléphone").foregroundStyle(.gray)
                            )
                            .foregroundStyle(.black)
                            .autocapitalization(.none)
                            .keyboardType(.emailAddress)
                            .padding()
                            .background(Color.gray.opacity(0.25))
                            .cornerRadius(10)
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Mots de passe")
                                .font(.system(size: 14))
                                .foregroundColor(.black.opacity(0.6))
                            
                            SecureField(
                                "",
                                text: $password,
                                prompt: Text("Votre mot de passe").foregroundStyle(.gray)
                            )
                            .foregroundStyle(.black)
                            .padding()
                            .background(Color.gray.opacity(0.25))
                            .cornerRadius(10)
                            
                            Button("Mots de passe oublié ?") {}
                                .font(.system(size: 12))
                                .foregroundColor(.accentColor)
                                .padding(.leading, 6)
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                    
                    HStack(spacing: 16) {
                        Button("S'inscrire") {
                            showSignUp = true
                        }
                        .buttonStyle(PurpleButtonStyle())
                        
                        Button("Connecter") {
                            signIn()
                        }
                        .buttonStyle(PurpleButtonStyle())
                    }
                    .padding(.bottom, 24)
                }
                .background(Color.darkwhite)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.darkpurple, lineWidth: 3)
                )
                .shadow(color: Color.darkpurple.opacity(0.5), radius: 12, x: 0, y: 6)
                .padding(.horizontal, 28)
                
                Spacer()
            }
        }
        .sheet(isPresented: $showSignUp) {
            SignUpView()
        }
    }
    
    private func signIn() {
        guard !mail.isEmpty, !password.isEmpty else {
            errorMessage = "Email et mot de passe requis"
            return
        }
        guard let user = allUsers.first(where: {
            $0.userMail.lowercased() == mail.lowercased() &&
            $0.userPassword == password
        }) else {
            errorMessage = "Email ou mot de passe incorrect"
            return
        }
        allUsers.forEach { $0.userIsConnected = false }
        user.userIsConnected = true
        errorMessage = ""
        try? context.save()
    }
}

struct PurpleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .semibold))
            .foregroundColor(.darkwhite)
            .padding(.horizontal, 28)
            .padding(.vertical, 12)
            .background(Color.darkpurple)
            .cornerRadius(25)
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}

#Preview {
    SignInView()
        .modelContainer(for: [User.self, Game.self])
}
