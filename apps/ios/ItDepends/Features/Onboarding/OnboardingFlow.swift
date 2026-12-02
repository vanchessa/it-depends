import SwiftUI
import UIKit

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
                .onboardingNavigation()
                .navigationDestination(for: OnboardingRoute.self) { route in
                    switch route {
                    case .level:
                        LevelOnboardingScreen(store: store, copy: copy, onContinue: openConsent, onSkip: skipLevel)
                            .onboardingNavigation()
                    case .consent:
                        ConsentOnboardingScreen(store: store, copy: copy, onAnswer: finish)
                            .onboardingNavigation()
                    }
                }
                .onAppear {
                    recordStep(for: path)
                }
                .onChange(of: path) { _, newPath in
                    recordStep(for: newPath)
                }
        }
    }

    private func recordStep(for path: [OnboardingRoute]) {
        switch path.last {
        case nil:
            store.markStep(.hello)
        case .level:
            store.markStep(.level)
        case .consent:
            store.markStep(.consent)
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

private extension View {
    func onboardingNavigation() -> some View {
        toolbar(.hidden, for: .navigationBar)
            .background(OnboardingPopGestureEnabler())
    }
}

private struct OnboardingPopGestureEnabler: UIViewControllerRepresentable {
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    func makeUIViewController(context: Context) -> HostController {
        HostController(coordinator: context.coordinator)
    }

    func updateUIViewController(_ uiViewController: HostController, context: Context) {
        uiViewController.coordinator.install(on: uiViewController)
    }

    final class HostController: UIViewController {
        let coordinator: Coordinator

        init(coordinator: Coordinator) {
            self.coordinator = coordinator
            super.init(nibName: nil, bundle: nil)
        }

        @available(*, unavailable)
        required init?(coder: NSCoder) {
            fatalError("init(coder:) is not used")
        }

        override func viewDidLoad() {
            super.viewDidLoad()
            view.backgroundColor = .clear
            view.isUserInteractionEnabled = false
        }

        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
            coordinator.install(on: self)
        }
    }

    final class Coordinator: NSObject, UIGestureRecognizerDelegate {
        private weak var navigationController: UINavigationController?

        func install(on controller: UIViewController) {
            guard let navigationController = controller.navigationController else { return }
            self.navigationController = navigationController
            navigationController.interactivePopGestureRecognizer?.isEnabled = true
            navigationController.interactivePopGestureRecognizer?.delegate = self
        }

        func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
            (navigationController?.viewControllers.count ?? 0) > 1
        }
    }
}
