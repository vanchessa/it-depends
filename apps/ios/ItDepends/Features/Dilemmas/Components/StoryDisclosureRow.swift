import SwiftUI

struct StoryDisclosureRow: View {
    let story: DocStory
    @State private var isOpen = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                isOpen.toggle()
            } label: {
                HStack {
                    Text(Chrome.story)
                        .font(.body)
                        .foregroundStyle(AppColor.title)
                    Spacer()
                    Image(systemName: isOpen ? "chevron.down" : "chevron.right")
                        .font(.footnote)
                        .foregroundStyle(AppColor.secondary)
                }
            }
            .buttonStyle(.plain)
            if isOpen {
                ForEach(story.paragraphs, id: \.self) { paragraph in
                    Text(paragraph)
                        .font(.body)
                        .foregroundStyle(AppColor.paragraph)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if !story.punchline.isEmpty {
                    Text(story.punchline)
                        .font(.body)
                        .foregroundStyle(AppColor.paragraph)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }
}
