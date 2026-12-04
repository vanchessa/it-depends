import SwiftUI

struct DilemmaReviewScreen: View {
    let slug: String
    @ObservedObject var content: ContentStore
    @Binding var path: NavigationPath
    @State private var dilemma: Dilemma?
    @State private var topic: TopicDetail?
    @State private var nextItem: DilemmaSummary?

    private let percentChipMinimum = 20

    var body: some View {
        ScrollView {
            Group {
                if let dilemma {
                    DilemmaReviewLayout(
                        title: dilemma.title,
                        chosenLabel: chosenLabel(dilemma),
                        samePercent: samePercent(dilemma),
                        docText: docText(dilemma),
                        depends: dilemma.review?.dependsOn ?? "",
                        options: dilemma.review?.behind ?? [],
                        links: links(dilemma),
                        nextTitle: nextItem?.title,
                        shareURL: shareURL(dilemma),
                        onBack: { path.removeLast() },
                        onNext: openNext
                    )
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding(.top, 48)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 34)
        }
        .background(AppColor.surface)
        .navigationBarHidden(true)
        .task { await load() }
    }

    private func load() async {
        let loaded = await content.dilemma(slug: slug)
        dilemma = loaded
        nextItem = content.randomUnread(excluding: slug)
        if let topicSlug = loaded?.topic?.slug {
            topic = await content.topic(idOrSlug: topicSlug)
        }
    }

    private func chosenLabel(_ dilemma: Dilemma) -> String {
        dilemma.options.first { $0.id == dilemma.votedOption }?.label
            ?? dilemma.review?.behind.first { $0.yours }?.label
            ?? ""
    }

    private func samePercent(_ dilemma: Dilemma) -> Int? {
        guard let results = dilemma.results,
              results.total >= percentChipMinimum,
              let percent = results.sameAsYou
        else { return nil }
        return percent
    }

    private func docText(_ dilemma: Dilemma) -> String {
        let reaction = dilemma.review?.reaction.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        if !reaction.isEmpty { return reaction }
        return dilemma.review?.contextHint ?? ""
    }

    private func shareURL(_ dilemma: Dilemma) -> URL {
        URL(string: "https://pocketdilemmas.app/\(AppLanguage.code)/d/\(dilemma.slug)")
            ?? URL(string: "https://pocketdilemmas.app")!
    }

    private func links(_ dilemma: Dilemma) -> [ReviewLink] {
        var rows: [ReviewLink] = []
        if let story = dilemma.review?.story, !story.paragraphs.isEmpty || !story.punchline.isEmpty {
            rows.append(ReviewLink(
                id: "story",
                title: Chrome.story,
                subtitle: Chrome.storyHow,
                trailing: Chrome.storyMinute,
                action: { path.append(ContentRoute.story(dilemma.slug)) }
            ))
        }
        if let review = dilemma.review, review.practicePitch != nil || review.practiceTitle != nil {
            let name = review.practiceTitle ?? Chrome.practiceName
            rows.append(ReviewLink(
                id: "practice",
                title: Chrome.practiceRow(name),
                subtitle: review.practicePitch ?? "",
                trailing: nil,
                action: { path.append(ContentRoute.practice(dilemma.slug)) }
            ))
        }
        if let linked = dilemma.topic {
            rows.append(ReviewLink(
                id: "theory",
                title: Chrome.theory(linked.title),
                subtitle: topic?.teaser ?? dilemma.review?.bridgeText ?? "",
                trailing: topic.map { Chrome.minutes($0.readTimeMin) },
                action: { path.append(ContentRoute.topic(linked.slug)) }
            ))
        }
        return rows
    }

    private func openNext() {
        guard let nextItem else { return }
        path.append(ContentRoute.dilemma(nextItem.slug))
    }
}
