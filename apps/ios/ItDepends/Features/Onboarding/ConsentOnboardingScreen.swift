import SwiftUI

struct ConsentOnboardingScreen: View {
    @ObservedObject var store: OnboardingStore
    let copy: OnboardingCopy
    var onAnswer: (Bool) -> Void

    @State private var showsPrivacy = false

    var body: some View {
        VStack(spacing: 0) {
            OnboardingTopBar()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    DocReactionBubble(name: copy.docName, text: copy.consentDocLine)
                    ScreenTitle(text: copy.consentTitle)
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(Array(copy.points.enumerated()), id: \.offset) { _, point in
                            ConsentBullet(text: point.text, isNegative: point.isNegative)
                        }
                    }
                    ConsentFooter(
                        note: copy.consentNote,
                        linkTitle: copy.privacyLink,
                        onOpenPrivacy: { showsPrivacy = true }
                    )
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }
            VStack(spacing: 16) {
                OnboardingProgress(current: 2, total: 3)
                VStack(spacing: 8) {
                    PrimaryButton(title: copy.yes) { onAnswer(true) }
                    SecondaryButton(title: copy.no) { onAnswer(false) }
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 8)
        }
        .background(AppColor.surface)
        .onAppear { store.markStep(.consent) }
        .sheet(isPresented: $showsPrivacy) {
            PrivacyPolicyView(title: copy.privacyTitle, text: copy.privacyBody)
        }
    }
}

#Preview("Light") {
    ConsentOnboardingScreen(store: OnboardingStore(), copy: .current, onAnswer: { _ in })
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    ConsentOnboardingScreen(store: OnboardingStore(), copy: .current, onAnswer: { _ in })
        .preferredColorScheme(.dark)
}

private struct ConsentFooter: View {
    let note: String
    let linkTitle: String
    var onOpenPrivacy: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(note)
                .font(.system(size: 15))
                .foregroundStyle(AppColor.body)
            Button(action: onOpenPrivacy) {
                Text(linkTitle)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(AppColor.progress)
            }
            .buttonStyle(.plain)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
