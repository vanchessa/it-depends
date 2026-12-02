import SwiftUI

struct OnboardingFlow: View {
    @ObservedObject var store: OnboardingStore
    private let copy = OnboardingCopy.current
    @State private var path: [OnboardingRoute]

    init(store: OnboardingStore) {
        self._store = ObservedObject(wrappedValue: store)
        self._path = State(initialValue: store.resumeAtConsent ? [.consent] : [])
    }

    var body: some View {
        NavigationStack(path: $path) {
            WelcomeOnboardingScreen(copy: copy, onContinue: openLevel, onSkip: openConsentSkippingLevel)
                .navigationDestination(for: OnboardingRoute.self) { route in
                    switch route {
                    case .level:
                        LevelOnboardingScreen(store: store, copy: copy, onContinue: openConsent, onSkip: skipLevel)
                    case .consent:
                        ConsentOnboardingScreen(store: store, copy: copy, onAnswer: finish)
                    }
                }
                .toolbar(.hidden, for: .navigationBar)
                .onAppear {
                    if path.isEmpty {
                        store.markStep(.hello)
                    }
                }
        }
    }

    private func openLevel() {
        path.append(.level)
    }

    private func openConsent() {
        path.append(.consent)
    }

    private func openConsentSkippingLevel() {
        store.clearLevel()
        path.append(.consent)
    }

    private func skipLevel() {
        store.clearLevel()
        path.append(.consent)
    }

    private func finish(_ granted: Bool) {
        store.complete(granted: granted, message: granted ? copy.toastYes : copy.toastNo)
    }
}
