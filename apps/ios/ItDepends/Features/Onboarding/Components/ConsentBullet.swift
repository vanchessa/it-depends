import SwiftUI

struct ConsentBullet: View {
    let text: String
    let isNegative: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: isNegative ? "minus.circle.fill" : "checkmark.circle.fill")
                .font(.system(size: 18))
                .foregroundStyle(isNegative ? AppColor.skip : AppColor.progress)
                .accessibilityHidden(true)
            Text(text)
                .font(.system(size: 17))
                .foregroundStyle(AppColor.title)
                .lineSpacing(5)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
