import SwiftUI

struct MainTabView: View {
    enum Tab: Hashable {
        case log, album, stats
    }

    @State private var selection: Tab = .log

    var body: some View {
        TabView(selection: $selection) {
            HomeView()
                .tabItem {
                    Label("Loggen", systemImage: "plus.circle")
                }
                .tag(Tab.log)

            AlbumView()
                .tabItem {
                    Label("Album", systemImage: "folder")
                }
                .tag(Tab.album)

            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.fill")
                }
                .tag(Tab.stats)
        }
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}
