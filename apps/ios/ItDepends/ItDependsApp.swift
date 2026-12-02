import SwiftUI

@main
struct ItDependsApp: App {
    init() {
        AppLanguage.recordLaunch()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
