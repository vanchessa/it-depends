import SwiftUI

struct OnboardingTopBar: View {
    var skipTitle: String?
    var onSkip: () -> Void = {}

    var body: some View {
        HStack {
            Spacer()
            if let skipTitle {
                SkipActionButton(title: skipTitle, action: onSkip)
            }
        }
        .frame(minHeight: 44)
        .padding(.horizontal, 16)
        .padding(.top, 4)
        .padding(.bottom, 8)
    }
}
