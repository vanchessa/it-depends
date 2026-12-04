import SwiftUI

struct ReviewSection: View {
    let title: String
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)
                .foregroundStyle(AppColor.title)
            Text(text)
                .font(.body)
                .foregroundStyle(AppColor.paragraph)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
