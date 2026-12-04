import SwiftUI

struct ContentView: View {
    @StateObject private var store = OnboardingStore()
    @StateObject private var content = ContentStore()

    var body: some View {
        Group {
            if store.isComplete {
                AppShell(store: store, content: content)
            } else {
                OnboardingFlow(store: store)
            }
        }
    }
}
