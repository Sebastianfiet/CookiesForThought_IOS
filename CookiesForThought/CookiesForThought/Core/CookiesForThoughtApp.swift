import SwiftUI

@main
struct CookiesForThoughtApp: App {
    @StateObject private var app = AppState.shared

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(app)
        }
    }
}
