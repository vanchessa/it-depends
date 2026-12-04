import SwiftUI

struct StoryBlock: View {
    let story: DocStory

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(Chrome.story)
                .font(.title3.weight(.bold))
                .foregroundStyle(AppColor.title)
            ForEach(story.paragraphs, id: \.self) { paragraph in
                Text(paragraph)
                    .font(.body)
                    .foregroundStyle(AppColor.paragraph)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if !story.punchline.isEmpty {
                Text(story.punchline)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(AppColor.title)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
