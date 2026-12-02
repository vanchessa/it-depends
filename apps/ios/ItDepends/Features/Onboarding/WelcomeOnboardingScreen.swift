import SwiftUI

struct WelcomeOnboardingScreen: View {
    let copy: OnboardingCopy
    var onContinue: () -> Void
    var onSkip: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            OnboardingTopBar(skipTitle: copy.skip, onSkip: onSkip)
            GeometryReader { geo in
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        DocPortrait(accessibilityName: copy.docAccessibility)
                        ScreenTitle(text: copy.helloTitle)
                        VStack(alignment: .leading, spacing: 12) {
                            BodyText(text: copy.helloLead)
                            BodyText(text: copy.helloRest)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 4)
                    .padding(.bottom, 16)
                    .frame(maxWidth: .infinity, minHeight: geo.size.height, alignment: .top)
                }
                .scrollBounceBehavior(.basedOnSize)
            }
            VStack(spacing: 16) {
                OnboardingProgress(current: 0, total: 3)
                PrimaryButton(title: copy.helloButton, action: onContinue)
            }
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
