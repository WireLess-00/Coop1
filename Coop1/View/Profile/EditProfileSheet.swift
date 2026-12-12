//
//  EditProfileSheet.swift
//  Coop1
//
//  Created by Apprenant 102 on 12/12/2026.
//

import SwiftUI
import SwiftData
import PhotosUI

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
                    // photo de profil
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

                    // bio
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

                    // badges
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

    // enregistre les modifs dans SwiftData (photo compressée en base64 si changée)
    private func save() {
        user.userBio = bio
        user.userTitle = selectedTitles
        if let img, let data = img.jpegData(compressionQuality: 0.7) {
            user.userAvatar = data.base64EncodedString()
        }
        try? context.save()
    }

    // affiche la nouvelle photo choisie si dispo, sinon l'avatar actuel
    @ViewBuilder
    private var avatarPreview: some View {
        if let img = img {
            Image(uiImage: img)
        } else {
            ProfileAvatarView(user: user, fontSize: 52)
        }
    }
}
