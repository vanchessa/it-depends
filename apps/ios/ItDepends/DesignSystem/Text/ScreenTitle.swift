import SwiftUI

struct ScreenTitle: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 28, weight: .bold))
            .foregroundStyle(AppColor.title)
            .lineSpacing(6)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
