import SwiftUI
import SwiftData
import PhotosUI

struct OwnerProfileView: View {
    @Environment(\.modelContext) private var context
    @Query private var allUsers: [User]
    
    let user: User
    
    @State private var isEditingBio = false
    @State private var newBio = ""
    @State private var isEditingAvatar = false
    
    var endorseStatus: (label: String, color: Color) {
        switch user.userEndorse {
        case ..<0:
            return ("⚠️ Attention à ton comportement", .red)
        case 0:
            return ("Neutre", .gray)
        case 1...19:
            return ("Membre actif", .blue)
        default:
            return ("Mentor", .purple)
        }
    }
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 0) {
                    // Avatar avec bouton modifier
                    ZStack(alignment: .bottomTrailing) {
                        avatarView
                            .frame(width: 110, height: 110)
                        
                        Button {
                            isEditingAvatar = true
                        } label: {
                            Image(systemName: "camera.fill")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.darkwhite)
                                .frame(width: 30, height: 30)
                                .background(Color.darkpurple)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.bg, lineWidth: 2))
                        }
                    }
                    .padding(.top, 40)
                    
                    Text(user.userPseudo)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.darkwhite)
                        .padding(.top, 12)
                    
                    Text("@\(user.userMail)")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                        .padding(.top, 4)
                    
                    HStack(spacing: 40) {
                        VStack(spacing: 4) {
                            Text("\(user.userFriends.count)")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.darkwhite)
                            Text("Amis")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                        
                        VStack(spacing: 4) {
                            Text("\(user.userEndorse)")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.darkwhite)
                            Text("Endorsements")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                        
                        VStack(spacing: 4) {
                            Text("\(user.userGames.count)")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.darkwhite)
                            Text("Jeux")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.top, 24)
                    
                    Text(endorseStatus.label)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(endorseStatus.color)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 6)
                        .background(endorseStatus.color.opacity(0.15))
                        .cornerRadius(15)
                        .padding(.top, 20)
                    
                    // Bio centrée
                    VStack(spacing: 8) {
                        HStack {
                            Spacer()
                            Text("Bio")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.darkwhite)
                            Button {
                                newBio = user.userBio
                                isEditingBio = true
                            } label: {
                                Image(systemName: "pencil")
                                    .font(.system(size: 12))
                                    .foregroundColor(.darkpurple)
                            }
                            .padding(.leading, 6)
                            Spacer()
                        }
                        
                        Text(user.userBio.isEmpty ? "Aucune bio" : user.userBio)
                            .font(.system(size: 14))
                            .foregroundColor(.darkwhite.opacity(0.8))
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 40)
                    }
                    .padding(.top, 20)
                    
                    if !user.userTitle.isEmpty {
                        HStack(spacing: 8) {
                            ForEach(user.userTitle, id: \.self) { title in
                                Text(title.rawValue)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(.darkwhite)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 4)
                                    .background(Color.darkpurple.opacity(0.4))
                                    .cornerRadius(12)
                            }
                        }
                        .padding(.top, 16)
                    }
                    
                    VStack(spacing: 12) {
                        Button("Se déconnecter") {
                            allUsers.forEach { $0.userIsConnected = false }
                            try? context.save()
                        }
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.darkwhite)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color.darkpurple)
                        .cornerRadius(25)
                        .padding(.top, 30)
                        
                        Button("Supprimer le compte") {
                            context.delete(user)
                            try? context.save()
                        }
                        .font(.system(size: 14))
                        .foregroundColor(.red)
                        .padding(.bottom, 40)
                    }
                    .padding(.horizontal, 40)
                }
            }
        }
        .sheet(isPresented: $isEditingBio) {
            EditBioSheet(currentBio: $newBio) { updatedBio in
                user.userBio = updatedBio
                try? context.save()
            }
        }
        .sheet(isPresented: $isEditingAvatar) {
            EditAvatarSheet(user: user)
        }
    }
    
    @ViewBuilder
    private var avatarView: some View {
        if let image = loadImage() {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
                .frame(width: 110, height: 110)
                .clipShape(Circle())
        } else {
            Circle()
                .fill(Color.darkpurple)
                .overlay(
                    Text(String(user.userPseudo.prefix(1)))
                        .font(.system(size: 44, weight: .bold))
                        .foregroundColor(.darkwhite)
                )
        }
    }
    
    private func loadImage() -> UIImage? {
        let avatar = user.userAvatar
        if avatar.isEmpty { return nil }
        
        // Si c'est une URL (users de test)
        if avatar.hasPrefix("http"), let url = URL(string: avatar) {
            if let data = try? Data(contentsOf: url) {
                return UIImage(data: data)
            }
        }
        
        // Si c'est du base64 (photo choisie)
        if let data = Data(base64Encoded: avatar) {
            return UIImage(data: data)
        }
        
        return nil
    }
}

// MARK: - Sheet Bio
struct EditBioSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var currentBio: String
    var onSave: (String) -> Void
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.gray.opacity(0.1))
                    
                    TextEditor(text: $currentBio)
                        .multilineTextAlignment(.center)
                        .scrollContentBackground(.hidden)
                        .padding(8)
                }
                .frame(height: 200)
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationTitle("Modifier la bio")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Enregistrer") {
                        onSave(currentBio)
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Sheet Avatar
struct EditAvatarSheet: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    let user: User
    
    @State private var pickerItem: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                if let image = selectedImage {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 150, height: 150)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.darkpurple, lineWidth: 3))
                } else {
                    Circle()
                        .fill(Color.darkpurple)
                        .frame(width: 150, height: 150)
                        .overlay(
                            Text(String(user.userPseudo.prefix(1)))
                                .font(.system(size: 60, weight: .bold))
                                .foregroundColor(.darkwhite)
                        )
                }
                
                PhotosPicker(selection: $pickerItem, matching: .images) {
                    HStack {
                        Image(systemName: "photo.on.rectangle.angled")
                        Text("Choisir une photo")
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.darkwhite)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 12)
                    .background(Color.darkpurple)
                    .cornerRadius(25)
                }
                
                Spacer()
            }
            .padding(.top, 30)
            .navigationTitle("Photo de profil")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Enregistrer") {
                        saveAvatar()
                        dismiss()
                    }
                    .disabled(selectedImage == nil)
                }
            }
            .onChange(of: pickerItem) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        selectedImage = image
                    }
                }
            }
        }
    }
    
    private func saveAvatar() {
        guard let image = selectedImage,
              let data = image.jpegData(compressionQuality: 0.7) else { return }
        
        // On encode en base64 et on stocke directement dans user.userAvatar
        user.userAvatar = data.base64EncodedString()
        try? context.save()
    }
}

#Preview {
    let container = try! ModelContainer(for: User.self, Game.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    let user = User(
        userMail: "test@mail.com",
        userPseudo: "TestUser",
        userPassword: "123",
        userAvatar: "",
        userIsConnected: true,
        userGames: [],
        userFriends: [],
        userTitle: [.chill],
        userEndorse: 12,
        userBio: "Joueuse chill"
    )
    container.mainContext.insert(user)
    return OwnerProfileView(user: user)
        .modelContainer(container)
}
