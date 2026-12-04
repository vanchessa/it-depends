import SwiftUI

struct StatusMessage: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.body)
            .foregroundStyle(AppColor.paragraph)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
