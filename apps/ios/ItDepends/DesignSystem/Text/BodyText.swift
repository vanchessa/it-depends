import SwiftUI
import UIKit

struct BodyText: View {
    let text: String

    var body: some View {
        Text(styled)
            .foregroundStyle(AppColor.paragraph)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var styled: AttributedString {
        let lineHeight = 17 * 1.45
        let paragraph = NSMutableParagraphStyle()
        paragraph.minimumLineHeight = lineHeight
        paragraph.maximumLineHeight = lineHeight

        var attributes = AttributeContainer()
        attributes.font = .systemFont(ofSize: 17)
        attributes.paragraphStyle = paragraph

        var value = AttributedString(text)
        value.mergeAttributes(attributes)
        return value
    }
}
