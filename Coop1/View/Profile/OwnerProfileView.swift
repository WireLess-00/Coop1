import SwiftUI
import SwiftData
import PhotosUI

struct OwnerProfileView: View {
    @Environment(\.modelContext) private var context
    @Query private var allUsers: [User]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]

    @State private var showEdit = false
    @State private var showFriends = false
    @State private var showLogoutAlert = false
    @State private var selectedFriend: User?

    private var user: User? {
        connectedUsers.first
    }

    // Grille de 3 colonnes pour l'affichage vertical des jeux
    private let gameColumns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.bg.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 24) {

                        // Bouton "Modifier le profil" en haut à droite
                        HStack {
                            Spacer()

                            Button {
                                showEdit = true
                            } label: {
                                HStack(spacing: 6) {
                                    Image(systemName: "person.crop.circle.badge.checkmark")
                                        .font(.system(size: 14, weight: .semibold))
                                    Text("Modifier le profil")
                                        .font(.system(size: 13, weight: .semibold))
                                }
                                .foregroundColor(.darkwhite)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 9)
                                .background(Color.darkpurple.opacity(0.6))
                                .clipShape(Capsule())
                                .overlay(Capsule().stroke(Color.white.opacity(0.2), lineWidth: 1))
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 10)

                        if let user = user {
                            VStack(spacing: 16) {
                                avatarView(for: user)
                                    .frame(width: 110, height: 110)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(Color.darkwhite.opacity(0.2), lineWidth: 2))

                                Text(user.userPseudo)
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundColor(.darkwhite)
                            }

                            HStack(spacing: 40) {
                                friendsStatButton(user: user)
                                statBlock(user.userEndorse, "Recommandations")
                                statBlock(user.userGames.count, "Jeux")
                            }

                            if showFriends && !user.userFriends.isEmpty {
                                friendsSection(user: user)
                            }

                            if !user.userBio.isEmpty {
                                VStack(spacing: 8) {
                                    Text("Bio")
                                        .font(.system(size: 18, weight: .semibold))
                                        .foregroundColor(.darkwhite)
                                    Text(user.userBio)
                                        .font(.system(size: 14))
                                        .foregroundColor(.darkwhite.opacity(0.85))
                                        .multilineTextAlignment(.center)
                                        .lineSpacing(4)
                                        .frame(maxWidth: .infinity)
                                        .padding(.horizontal, 40)
                                }
                            }

                            VStack(spacing: 12) {
                                Text("Badges")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.darkwhite)

                                if user.userTitle.isEmpty {
                                    Text("Aucun badge")
                                        .font(.system(size: 13))
                                        .foregroundColor(.gray)
                                } else {
                                    HStack(spacing: 8) {
                                        ForEach(user.userTitle, id: \.self) { title in
                                            badgeView(title: title)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }

                            // Section "Mes Jeux" en affichage vertical (grille 3 colonnes)
                            VStack(spacing: 12) {
                                Text("Mes Jeux")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.darkwhite)
                                    .frame(maxWidth: .infinity)

                                if !user.userGames.isEmpty {
                                    LazyVGrid(columns: gameColumns, spacing: 14) {
                                        ForEach(user.userGames) { game in
                                            NavigationLink {
                                                LibraryDetailView(game: game)
                                            } label: {
                                                gameCard(game)
                                            }
                                            .buttonStyle(.plain)
                                        }
                                    }
                                    .padding(.horizontal, 24)
                                }
                            }
                        }

                        // Bouton Déconnexion en grand tout en bas
                        Button {
                            showLogoutAlert = true
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "arrow.right.square")
                                Text("Déconnexion")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.darkwhite)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.red.opacity(0.6))
                            .clipShape(Capsule())
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 12)
                        .padding(.bottom, 30)
                    }
                    .padding(.top, 20)
                }
            }
        }
        .sheet(isPresented: $showEdit) {
            if let user = user { EditProfileSheet(user: user) }
        }
        .sheet(item: $selectedFriend) { friend in
            FriendProfileView(friend: friend)
        }
        // Popup de confirmation de déconnexion
        .alert("Se déconnecter ?", isPresented: $showLogoutAlert) {
            Button("Annuler", role: .cancel) {}
            Button("Se déconnecter", role: .destructive) {
                logout()
            }
        } message: {
            Text("Tu seras ramené à l'écran de connexion. Tes données sont conservées.")
        }
    }

    // MARK: - Déconnexion
    private func logout() {
        allUsers.forEach { $0.userIsConnected = false }
        try? context.save()
        print("DÉCONNECTÉ")
    }

    // MARK: - Bouton compteur Amis (cliquable)
    private func friendsStatButton(user: User) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                showFriends.toggle()
            }
        } label: {
            VStack(spacing: 4) {
                Text("\(user.userFriends.count)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.darkwhite)
                HStack(spacing: 3) {
                    Text("Amis")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                    if !user.userFriends.isEmpty {
                        Image(systemName: showFriends ? "chevron.up" : "chevron.down")
                            .font(.system(size: 9))
                            .foregroundColor(.gray)
                    }
                }
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Section Amis (dépliable)
    private func friendsSection(user: User) -> some View {
        VStack(spacing: 12) {
            Text("Amis")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.darkwhite)

            HStack(spacing: 14) {
                ForEach(user.userFriends) { friend in
                    Button {
                        selectedFriend = friend
                    } label: {
                        avatarView(for: friend)
                            .frame(width: 50, height: 50)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.darkwhite.opacity(0.2), lineWidth: 2))
                    }
                }
            }
            .frame(maxWidth: .infinity)
        }
        .transition(.opacity.combined(with: .move(edge: .top)))
    }

    private func statBlock(_ value: Int, _ label: String) -> some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.darkwhite)
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.gray)
        }
    }

    private func badgeView(title: Title) -> some View {
        HStack(spacing: 4) {
            Image(systemName: badgeIcon(for: title))
                .font(.system(size: 10))
            Text(title.rawValue.capitalized)
                .font(.system(size: 12, weight: .medium))
        }
        .foregroundColor(.darkwhite)
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .background(badgeColor(for: title).opacity(0.3))
        .clipShape(Capsule())
    }

    private func badgeColor(for title: Title) -> Color {
        switch title {
        case .beginner: return .gray
        case .mentor: return .purple
        case .chill: return .blue
        case .comp: return .orange
        }
    }

    private func badgeIcon(for title: Title) -> String {
        switch title {
        case .beginner: return "star"
        case .mentor: return "graduationcap.fill"
        case .chill: return "leaf.fill"
        case .comp: return "flame.fill"
        }
    }

    // Carte adaptée à la largeur de la colonne
    private func gameCard(_ game: Game) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            AsyncImage(url: game.gameImage) { phase in
                if let image = phase.image {
                    image.resizable().scaledToFill()
                } else {
                    Color.darkpurple.opacity(0.3)
                }
            }
            .frame(height: 140)
            .frame(maxWidth: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(game.gameName)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.darkwhite)
                .lineLimit(2)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private func avatarView(for user: User) -> some View {
        Group {
            if let data = Data(base64Encoded: user.userAvatar),
               !user.userAvatar.hasPrefix("http"),
               let img = UIImage(data: data) {
                Image(uiImage: img).resizable().scaledToFill()
            } else if let url = URL(string: user.userAvatar),
                      user.userAvatar.hasPrefix("http") {
                AsyncImage(url: url) { phase in
                    if let image = phase.image {
                        image.resizable().scaledToFill()
                    } else {
                        avatarPlaceholder(for: user)
                    }
                }
            } else {
                avatarPlaceholder(for: user)
            }
        }
    }

    private func avatarPlaceholder(for user: User) -> some View {
        Circle()
            .fill(Color.darkpurple)
            .overlay(
                Text(String(user.userPseudo.prefix(1)))
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.darkwhite)
            )
    }
}

struct EditProfileSheet: View {
    @Environment(\.modelContext) var context
    @Environment(\.dismiss) var dismiss
    let user: User

    @State private var bio = ""
    @State private var selectedTitles: [Title] = []
    @State private var picker: PhotosPickerItem?
    @State private var img: UIImage?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // 1. Photo de profil
                    Text("Photo de profil")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.darkwhite)

                    avatarPreview
                        .scaledToFill()
                        .frame(width: 130, height: 130)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.darkpurple, lineWidth: 3))

                    PhotosPicker(selection: $picker, matching: .images) {
                        Label("Choisir une photo", systemImage: "photo.on.rectangle.angled")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.darkwhite)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(Color.darkpurple)
                            .clipShape(Capsule())
                    }

                    Divider()
                        .background(Color.darkwhite.opacity(0.1))

                    // 2. Bio
                    Text("Bio")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.darkwhite)

                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.gray.opacity(0.1))
                        TextEditor(text: $bio)
                            .multilineTextAlignment(.center)
                            .scrollContentBackground(.hidden)
                            .padding(12)
                            .frame(height: 120)
                    }
                    .padding(.horizontal, 20)

                    Divider()
                        .background(Color.darkwhite.opacity(0.1))

                    // 3. Badges
                    Text("Badges")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.darkwhite)

                    VStack(spacing: 10) {
                        ForEach(Title.allCases, id: \.self) { title in
                            let isSelected = selectedTitles.contains(title)
                            Button {
                                if let idx = selectedTitles.firstIndex(of: title) {
                                    selectedTitles.remove(at: idx)
                                } else {
                                    selectedTitles.append(title)
                                }
                            } label: {
                                HStack {
                                    Text(title.rawValue.capitalized)
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(.darkwhite)
                                    Spacer()
                                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                                        .foregroundColor(isSelected ? .darkpurple : .gray)
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                                .background(Color.gray.opacity(0.12))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 16)
                .padding(.bottom, 30)
            }
            .background(Color.bg.ignoresSafeArea())
            .navigationTitle("Modifier le profil")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Enregistrer") {
                        save()
                        dismiss()
                    }
                }
            }
            .onAppear {
                bio = user.userBio
                selectedTitles = user.userTitle
            }
            .onChange(of: picker) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        img = UIImage(data: data)
                    }
                }
            }
        }
    }

    private func save() {
        user.userBio = bio
        user.userTitle = selectedTitles
        if let img, let data = img.jpegData(compressionQuality: 0.7) {
            user.userAvatar = data.base64EncodedString()
        }
        try? context.save()
    }

    @ViewBuilder
    private var avatarPreview: some View {
        if let img = img {
            Image(uiImage: img)
        } else if let data = Data(base64Encoded: user.userAvatar),
                  !user.userAvatar.hasPrefix("http"),
                  let uiImg = UIImage(data: data) {
            Image(uiImage: uiImg)
        } else if let url = URL(string: user.userAvatar),
                  user.userAvatar.hasPrefix("http") {
            AsyncImage(url: url) { phase in
                if let image = phase.image { image }
                else { avatarPlaceholder }
            }
        } else {
            avatarPlaceholder
        }
    }

    private var avatarPlaceholder: some View {
        Circle()
            .fill(Color.darkpurple)
            .overlay(
                Text(String(user.userPseudo.prefix(1)))
                    .font(.system(size: 52, weight: .bold))
                    .foregroundColor(.darkwhite)
            )
    }
}
