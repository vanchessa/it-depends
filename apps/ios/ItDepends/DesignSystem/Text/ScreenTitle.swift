import SwiftUI

struct ScreenTitle: View {
    let text: String
    @ScaledMetric(relativeTo: .title) private var size: CGFloat = 28
    @ScaledMetric(relativeTo: .title) private var spacing: CGFloat = 6

    var body: some View {
        Text(text)
            .font(.system(size: size, weight: .bold))
            .foregroundStyle(AppColor.title)
            .lineSpacing(spacing)
            .frame(maxWidth: .infinity, alignment: .leading)
            .fixedSize(horizontal: false, vertical: true)
    }
}
