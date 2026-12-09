import SwiftUI
import SwiftData
import PhotosUI

struct OwnerProfileView: View {
    @Environment(\.modelContext) private var context
    let user: User

    @State private var showEdit = false
    @State private var showBadges = false
    @State private var showGames = false

    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 28) {
                    avatarView
                        .frame(width: 110, height: 110)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.darkwhite.opacity(0.2), lineWidth: 2))

                    Text(user.userPseudo)
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.darkwhite)

                    Text(user.userMail)
                        .font(.system(size: 15))
                        .foregroundColor(.gray)

                    Button {
                        showEdit = true
                    } label: {
                        VStack(spacing: 8) {
                            Image(systemName: "person.crop.circle.badge.checkmark")
                                .font(.system(size: 22))
                                .foregroundColor(.darkpurple)
                                .frame(width: 48, height: 48)
                                .background(Color.darkpurple.opacity(0.12))
                                .clipShape(Circle())
                            Text("Modifier le\nprofil")
                                .font(.system(size: 12))
                                .foregroundColor(.darkwhite.opacity(0.85))
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.horizontal, 20)

                    HStack(spacing: 40) {
                        statBlock(user.userFriends.count, "Amis")
                        statBlock(user.userEndorse, "Endorsements")
                        statBlock(user.userGames.count, "Jeux")
                    }

                    Text("A propos")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.darkwhite.opacity(0.7))

                    Text(user.userBio.isEmpty ? "Aucune bio pour le moment" : user.userBio)
                        .font(.system(size: 14))
                        .foregroundColor(.darkwhite.opacity(0.85))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 40)

                    HStack {
                        Text("Badges")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.darkwhite)
                        Spacer()
                        Button {
                            showBadges = true
                        } label: {
                            Image(systemName: "pencil")
                                .font(.system(size: 13))
                                .foregroundColor(.darkpurple)
                                .padding(8)
                                .background(Color.darkpurple.opacity(0.15))
                                .clipShape(Circle())
                        }
                    }
                    .padding(.horizontal, 24)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            if user.userTitle.isEmpty {
                                Text("Aucun badge")
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray)
                            } else {
                                ForEach(user.userTitle, id: \.self) { title in
                                    badgeView(title: title)
                                }
                            }
                        }
                        .padding(.horizontal, 24)
                    }

                    HStack {
                        Text("Jeux favoris")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.darkwhite)
                        Spacer()
                        Button {
                            showGames = true
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.darkpurple)
                        }
                    }
                    .padding(.horizontal, 24)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 14) {
                            if user.userGames.isEmpty {
                                Text("Aucun jeu ajoutÃ©")
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray)
                            } else {
                                ForEach(user.userGames) { game in
                                    gameCard(game)
                                }
                            }
                        }
                        .padding(.horizontal, 24)
                    }

                    Spacer().frame(height: 40)
                }
                .padding(.top, 30)
            }
        }
        .sheet(isPresented: $showEdit) { EditProfileSheet(user: user) }
        .sheet(isPresented: $showBadges) { TitlePickerSheet(user: user) }
        .sheet(isPresented: $showGames) { GamePickerSheet(user: user) }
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
        let color = badgeColor(for: title)
        let icon = badgeIcon(for: title)
        return VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(color.gradient)
                    .frame(width: 70, height: 70)
                    .shadow(color: color.opacity(0.4), radius: 6, y: 3)
                Image(systemName: icon)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.darkwhite)
            }
            Text(title.rawValue.capitalized)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.darkwhite.opacity(0.8))
                .lineLimit(1)
        }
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

    @ViewBuilder
    private var avatarView: some View {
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
                    avatarPlaceholder
                }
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
                    .font(.system(size: 44, weight: .bold))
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

struct GamePickerSheet: View {
    @Environment(\.modelContext) var context
    @Environment(\.dismiss) var dismiss
    let user: User
    @Query private var allGames: [Game]
    @State private var search = ""

    var filteredGames: [Game] {
        if search.isEmpty {
            return allGames
        }
        return allGames.filter {
            $0.gameName.localizedCaseInsensitiveContains(search) ||
            $0.gameStudio.localizedCaseInsensitiveContains(search)
        }
    }

    var body: some View {
        NavigationStack {
            List(filteredGames) { game in
                let isFav = user.userGames.contains { $0.gameId == game.gameId }
                Button {
                    if let idx = user.userGames.firstIndex(where: { $0.gameId == game.gameId }) {
                        user.userGames.remove(at: idx)
                    } else {
                        user.userGames.append(game)
                    }
                    try? context.save()
                } label: {
                    HStack(spacing: 12) {
                        AsyncImage(url: game.gameImage) { phase in
                            if let img = phase.image {
                                img.resizable().scaledToFill()
                            } else {
                                Color.darkpurple.opacity(0.3)
                            }
                        }
                        .frame(width: 44, height: 60)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                        VStack(alignment: .leading, spacing: 2) {
                            Text(game.gameName)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.darkwhite)
                            Text(game.gameStudio)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }

                        Spacer()

                        Image(systemName: isFav ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(isFav ? .darkpurple : .gray)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.bg)
            .searchable(text: $search, prompt: "Rechercher un jeu ou un studio")
            .navigationTitle("Jeux favoris")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("OK") { dismiss() }
                }
            }
        }
    }
}
