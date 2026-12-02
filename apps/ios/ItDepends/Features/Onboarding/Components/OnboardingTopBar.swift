import SwiftUI

struct OnboardingTopBar: View {
    let current: Int
    let total: Int
    var skipTitle: String?
    var onSkip: () -> Void = {}

    var body: some View {
        ZStack {
            OnboardingProgress(current: current, total: total)
            if let skipTitle {
                HStack {
                    Spacer()
                    SkipActionButton(title: skipTitle, action: onSkip)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 4)
        .padding(.bottom, 8)
    }
}
