import SwiftUI
import UIKit

struct DocReactionBubble: View {
    let name: String
    let text: String
    @ScaledMetric(relativeTo: .caption) private var nameSize: CGFloat = 12
    @ScaledMetric(relativeTo: .body) private var replySize: CGFloat = 17
    @ScaledMetric(relativeTo: .body) private var replyLine: CGFloat = 22

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            DocAvatar()
            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.system(size: nameSize, weight: .semibold))
                    .foregroundStyle(AppColor.body)
                Text(reply)
                    .foregroundStyle(AppColor.title)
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

    private var reply: AttributedString {
        let paragraph = NSMutableParagraphStyle()
        paragraph.minimumLineHeight = replyLine
        paragraph.maximumLineHeight = replyLine

        var attributes = AttributeContainer()
        attributes.font = .systemFont(ofSize: replySize)
        attributes.paragraphStyle = paragraph

        var value = AttributedString(text)
        value.mergeAttributes(attributes)
        return value
    }
}

private struct DocAvatar: View {
    var body: some View {
        Image("Doc")
            .resizable()
            .scaledToFit()
            .frame(width: 31, height: 34)
            .frame(width: 40, height: 40, alignment: .top)
            .background(Circle().fill(AppColor.surface))
            .clipShape(Circle())
            .accessibilityHidden(true)
    }
}
