import SwiftUI

struct TopicScreen: View {
    let idOrSlug: String
    @ObservedObject var content: ContentStore
    @Environment(\.dismiss) private var dismiss
    @State private var topic: TopicDetail?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                BackLinkButton(title: Chrome.textBack) { dismiss() }
                if let topic {
                    if let category = topic.category?.name {
                        Text("\(category) · \(Chrome.minutes(topic.readTimeMin))")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(AppColor.accent)
                    }
                    Text(topic.title)
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(AppColor.title)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(topic.teaser)
                        .font(.body)
                        .foregroundStyle(AppColor.paragraph)
                        .fixedSize(horizontal: false, vertical: true)
                    StoryBlock(story: topic.story)
                    GuideBlock(guide: topic.guide)
                } else {
                    ProgressView()
                }
            }
            .padding(16)
        }
        .background(AppColor.surface)
        .navigationBarHidden(true)
        .task { topic = await content.topic(idOrSlug: idOrSlug) }
    }
}

private struct GuideBlock: View {
    let guide: TopicGuide

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(Chrome.guide)
                .font(.title3.weight(.bold))
                .foregroundStyle(AppColor.title)
            GuideSection(title: Chrome.what, text: guide.what)
            GuideSection(title: Chrome.helps, text: guide.helpsWhen)
            GuideSection(title: Chrome.notWhen, text: guide.notWhen)
            GuideSection(title: Chrome.mistakes, text: guide.mistakes)
            if !guide.patterns.isEmpty {
                GuideSection(title: Chrome.techniques, text: guide.patterns.joined(separator: "\n"))
            }
        }
    }
}

private struct GuideSection: View {
    let title: String
    let text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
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
