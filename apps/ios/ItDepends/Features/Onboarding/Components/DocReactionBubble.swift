import SwiftUI

struct DocReactionBubble: View {
    let name: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Image("Doc")
                .resizable()
                .scaledToFill()
                .frame(width: 36, height: 36)
                .clipShape(Circle())
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(AppColor.body)
                Text(text)
                    .font(.system(size: 16))
                    .foregroundStyle(AppColor.title)
                    .lineSpacing(5)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .background(AppColor.cloud)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(name). \(text)")
    }
}
