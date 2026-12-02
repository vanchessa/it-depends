import Foundation

enum ExperienceLevel: String, CaseIterable, Identifiable {
    case junior
    case middle
    case senior
    case lead

    var id: String { rawValue }
}

enum OnboardingRoute: Hashable {
    case level
    case consent
}

enum OnboardingStep: String {
    case hello
    case level
    case consent
    case done
}

@MainActor
final class OnboardingStore: ObservableObject {
    @Published private(set) var level: ExperienceLevel?
    @Published private(set) var completedAt: Date?
    @Published var toast: String?
    @Published private(set) var resumeAtConsent: Bool

    private let defaults = UserDefaults.standard

    private enum Key {
        static let level = "level"
        static let completed = "onboarding_completed_at"
        static let step = "onboarding_last_step"
        static let consent = "analytics_granted"
        static let version = "onboarding_version"
    }

    init() {
        resumeAtConsent = false
        if Self.launchResetsOnboarding {
            Self.clearStoredProgress(in: defaults)
        }
        if let raw = defaults.string(forKey: Key.level) {
            level = ExperienceLevel(rawValue: raw)
        }
        if let interval = defaults.object(forKey: Key.completed) as? Double {
            completedAt = Date(timeIntervalSince1970: interval)
        }
        let step = defaults.string(forKey: Key.step)
        resumeAtConsent = step == OnboardingStep.consent.rawValue && completedAt == nil
    }

    var isComplete: Bool { completedAt != nil }

    func select(_ level: ExperienceLevel) {
        self.level = level
        defaults.set(level.rawValue, forKey: Key.level)
    }

    func clearLevel() {
        level = nil
        defaults.removeObject(forKey: Key.level)
    }

    func reset() {
        Self.clearStoredProgress(in: defaults)
        level = nil
        completedAt = nil
        toast = nil
        resumeAtConsent = false
    }

    private static var launchResetsOnboarding: Bool {
        ProcessInfo.processInfo.arguments.contains("-resetOnboarding")
    }

    private static func clearStoredProgress(in defaults: UserDefaults) {
        defaults.removeObject(forKey: Key.level)
        defaults.removeObject(forKey: Key.completed)
        defaults.removeObject(forKey: Key.step)
        defaults.removeObject(forKey: Key.consent)
        defaults.removeObject(forKey: Key.version)
    }

    func markStep(_ step: OnboardingStep) {
        guard !isComplete else { return }
        defaults.set(step.rawValue, forKey: Key.step)
        resumeAtConsent = step == .consent
    }

    func complete(granted: Bool, message: String) {
        let now = Date()
        completedAt = now
        defaults.set(now.timeIntervalSince1970, forKey: Key.completed)
        defaults.set(granted, forKey: Key.consent)
        defaults.set(1, forKey: Key.version)
        defaults.set(OnboardingStep.done.rawValue, forKey: Key.step)
        resumeAtConsent = false
        toast = message
    }
}
