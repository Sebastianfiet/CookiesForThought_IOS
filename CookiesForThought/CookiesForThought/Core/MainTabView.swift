import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "timer") }

            StoreView()
                .tabItem { Label("Store", systemImage: "cart") }

            TipsView()
                .tabItem { Label("Tips", systemImage: "lightbulb") }

            StatsView()
                .tabItem { Label("Stats", systemImage: "chart.bar") }

            ConfigView()
                .tabItem { Label("Config", systemImage: "gearshape") }
        }
    }
}
