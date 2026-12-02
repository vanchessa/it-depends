import SwiftUI

struct OnboardingProgress: View {
    let current: Int
    let total: Int

    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<total, id: \.self) { index in
                Capsule()
                    .fill(index == current ? AppColor.progress : AppColor.progressInactive)
                    .frame(width: index == current ? 18 : 8, height: 6)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(String(format: String(localized: "Step %lld of %lld"), Int64(current + 1), Int64(total)))
    }
}
