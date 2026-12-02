import SwiftUI

struct WelcomeOnboardingScreen: View {
    let copy: OnboardingCopy
    var onContinue: () -> Void
    var onSkip: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            OnboardingTopBar(current: 0, total: 3, skipTitle: copy.skip, onSkip: onSkip)
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    DocPortrait(accessibilityName: copy.docAccessibility)
                    ScreenTitle(text: copy.helloTitle)
                    BodyText(text: copy.helloBody)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }
            PrimaryButton(title: copy.helloButton, action: onContinue)
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 8)
        }
        .background(AppColor.surface)
    }
}

#Preview("Light") {
    WelcomeOnboardingScreen(copy: .current, onContinue: {}, onSkip: {})
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    WelcomeOnboardingScreen(copy: .current, onContinue: {}, onSkip: {})
        .preferredColorScheme(.dark)
}
