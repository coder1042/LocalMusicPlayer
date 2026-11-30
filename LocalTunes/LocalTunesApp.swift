import SwiftUI

@main
struct LocalTunesApp: App {
    @StateObject private var player = MusicPlayerManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(player)
        }
    }
}
