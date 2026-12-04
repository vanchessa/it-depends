import SwiftUI

struct ReviewDocNote: View {
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            ReviewDocAvatar()
            Text(text)
                .font(.callout)
                .foregroundStyle(AppColor.title)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 16)
        .background(AppColor.fill)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

private struct ReviewDocAvatar: View {
    var body: some View {
        Image("Doc")
            .resizable()
            .scaledToFill()
            .frame(width: 48, height: 56, alignment: .top)
            .frame(width: 40, height: 40, alignment: .top)
            .background(Circle().fill(AppColor.docAvatarBg))
            .clipShape(Circle())
            .accessibilityHidden(true)
    }
}
