import SwiftUI

struct ContentView: View {
    @StateObject private var store = OnboardingStore()

    var body: some View {
        Group {
            if store.isComplete {
                AppShell(store: store)
            } else {
                OnboardingFlow(store: store)
            }
        }
    }
}
