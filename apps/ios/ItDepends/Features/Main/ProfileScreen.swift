import SwiftUI
import UIKit

struct ProfileScreen: View {
    let title: String

    #if DEBUG
    var resetTitle: String = ""
    var onResetOnboarding: () -> Void = {}
    #endif

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            ScreenTitle(text: title)
            LanguageSettingsRow(onOpenSettings: openLanguageSettings)
            resetSection
            Spacer()
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(AppColor.surface)
    }

    private func openLanguageSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url)
    }

    @ViewBuilder
    private var resetSection: some View {
        #if DEBUG
        ResetOnboardingButton(title: resetTitle, action: onResetOnboarding)
        #endif
    }
}

#if DEBUG
#Preview("Light") {
    ProfileScreen(title: String(localized: "Profile"), resetTitle: String(localized: "Reset onboarding"), onResetOnboarding: {})
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    ProfileScreen(title: String(localized: "Profile"), resetTitle: String(localized: "Reset onboarding"), onResetOnboarding: {})
        .preferredColorScheme(.dark)
}
#endif
