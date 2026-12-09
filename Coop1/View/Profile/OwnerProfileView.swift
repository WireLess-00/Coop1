import SwiftUI
import SwiftData
import PhotosUI

struct OwnerProfileView: View {
    @Environment(\.modelContext) private var context
    @Query private var allUsers: [User]
    @Query(filter: #Predicate<User> { $0.userIsConnected == true })
    private var connectedUsers: [User]

    @State private var showEdit = false
    @State private var showBadges = false
    @State private var showFriends = false
    @State private var showLogoutAlert = false
    @State private var selectedFriend: User?

    private var user: User? {
        connectedUsers.first
    }

    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {

                    // Boutons en haut : déconnexion (gauche) + modifier (droite)
                    HStack {
                        Button {
                            showLogoutAlert = true
                        } label: {
                            Image(systemName: "arrow.right.square")
                                .font(.system(size: 18))
                                .foregroundColor(.darkwhite)
                                .frame(width: 40, height: 40)
                                .background(Color.red.opacity(0.6))
                                .clipShape(Circle())
                        }

                        Spacer()

                        Button {
                            showEdit = true
                        } label: {
                            Image(systemName: "person.crop.circle.badge.checkmark")
                                .font(.system(size: 18))
                                .foregroundColor(.darkwhite)
                                .frame(width: 40, height: 40)
                                .background(Color.darkpurple.opacity(0.4))
                                .clipShape(Circle())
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
                            HStack(spacing: 8) {
                                Spacer()
                                Text("Badges")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.darkwhite)
                                Button {
                                    showBadges = true
                                } label: {
                                    Image(systemName: "pencil")
                                        .font(.system(size: 12))
                                        .foregroundColor(.darkpurple)
                                        .padding(6)
                                        .background(Color.darkpurple.opacity(0.15))
                                        .clipShape(Circle())
                                }
                                Spacer()
                            }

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

                        VStack(spacing: 12) {
                            Text("Biblioth\u{E8}que")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.darkwhite)
                                .frame(maxWidth: .infinity)

                            if !user.userGames.isEmpty {
                                if user.userGames.count <= 3 {
                                    HStack(spacing: 14) {
                                        ForEach(user.userGames) { game in
                                            gameCard(game)
                                        }
                                    }
                                    .frame(maxWidth: .infinity)
                                } else {
                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack(spacing: 14) {
                                            ForEach(user.userGames) { game in
                                                gameCard(game)
                                            }
                                        }
                                        .padding(.horizontal, 24)
                                    }
                                }
                            }
                        }
                    }

                    Spacer().frame(height: 40)
                }
                .padding(.top, 20)
            }
        }
        .sheet(isPresented: $showEdit) {
            if let user = user { EditProfileSheet(user: user) }
        }
        .sheet(isPresented: $showBadges) {
            if let user = user { TitlePickerSheet(user: user) }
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

    private func gameCard(_ game: Game) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            AsyncImage(url: game.gameImage) { phase in
                if let image = phase.image {
                    image.resizable().scaledToFill()
                } else {
                    Color.darkpurple.opacity(0.3)
                }
            }
            .frame(width: 110, height: 150)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(game.gameName)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.darkwhite)
                .lineLimit(2)
                .frame(width: 110, alignment: .leading)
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
    @State private var picker: PhotosPickerItem?
    @State private var img: UIImage?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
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
                            .frame(height: 140)
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.bottom, 30)
            }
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
            .onAppear { bio = user.userBio }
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

struct TitlePickerSheet: View {
    @Environment(\.modelContext) var context
    @Environment(\.dismiss) var dismiss
    let user: User

    var body: some View {
        NavigationStack {
            List(Title.allCases, id: \.self) { title in
                Button {
                    if let idx = user.userTitle.firstIndex(of: title) {
                        user.userTitle.remove(at: idx)
                    } else {
                        user.userTitle.append(title)
                    }
                    try? context.save()
                } label: {
                    HStack {
                        Text(title.rawValue.capitalized)
                            .foregroundColor(.darkwhite)
                        Spacer()
                        Image(systemName: user.userTitle.contains(title) ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(user.userTitle.contains(title) ? .darkpurple : .gray)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.bg)
            .navigationTitle("Badges")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("OK") { dismiss() }
                }
            }
        }
    }
}
