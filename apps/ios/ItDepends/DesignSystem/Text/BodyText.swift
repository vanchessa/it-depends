import SwiftUI

struct BodyText: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 17))
            .foregroundStyle(AppColor.body)
            .lineSpacing(5)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
