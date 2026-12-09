import SwiftUI
import SwiftData

struct TabuView: View {
    @State private var selectedTab = 2

    var body: some View {
        TabView(selection: $selectedTab) {
            DiscoverView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Découvrir")
                }
                .tag(0)

            SocialView()
                .tabItem {
                    Image(systemName: "person.3")
                    Text("Social")
                }
                .tag(1)

            HubView(selectedTab: $selectedTab)
                .tabItem {
                    Image(systemName: "house")
                    Text("Hub")
                }
                .tag(2)

            LibraryView()
                .tabItem {
                    Image(systemName: "gamecontroller")
                    Text("Jeux")
                }
                .tag(3)

            OwnerProfileView()
                .tabItem {
                    Image(systemName: "person")
                    Text("Profil")
                }
                .tag(4)
        }
        .tint(.darkpurple)
    }
}

#Preview {
    TabuView()
        .preferredColorScheme(.dark)
}
