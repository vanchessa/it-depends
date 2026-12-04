import SwiftUI

struct ReviewChoiceFocus: View {
    let title: String
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)
                .foregroundStyle(AppColor.title)
                .fixedSize(horizontal: false, vertical: true)
            Text(text)
                .font(.body)
                .foregroundStyle(AppColor.paragraph)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
