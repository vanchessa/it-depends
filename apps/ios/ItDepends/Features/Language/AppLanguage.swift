import Foundation

enum AppLanguage {
    static var code: String {
        let preferred = Bundle.main.preferredLocalizations.first ?? "en"
        return preferred.hasPrefix("uk") ? "uk" : "en"
    }

    static var deviceHasSingleLanguage: Bool {
        Locale.preferredLanguages.count <= 1
    }

    static func recordLaunch() {
        let defaults = UserDefaults.standard
        let current = code
        let previous = defaults.string(forKey: Key.last)
        defaults.set(current, forKey: Key.last)
        guard let previous, previous != current else { return }
        defaults.set(previous, forKey: Key.changedFrom)
        defaults.set(current, forKey: Key.changedTo)
    }

    private enum Key {
        static let last = "last_app_lang"
        static let changedFrom = "app_language_changed_from"
        static let changedTo = "app_language_changed_to"
    }
}
