import SwiftUI

struct SearchScreen: View {
    @ObservedObject var content: ContentStore
    @Binding var path: NavigationPath
    @State private var query = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                BackLinkButton(title: Chrome.textBack) { path.removeLast() }
                TextField(Chrome.searchPrompt, text: $query)
                    .textFieldStyle(.roundedBorder)
                if filteredDilemmas.isEmpty && filteredTopics.isEmpty && !query.isEmpty {
                    StatusMessage(text: Chrome.nothingFound)
                }
                ForEach(filteredDilemmas) { item in
                    MoreDilemmaCard(title: item.title, category: item.category, votedLabel: item.votedShortLabel) {
                        path.append(item.votedShortLabel == nil ? ContentRoute.dilemma(item.slug) : ContentRoute.review(item.slug))
                    }
                }
                ForEach(filteredTopics) { topic in
                    TheoryLinkRow(title: topic.title) {
                        path.append(ContentRoute.topic(topic.slug))
                    }
                }
            }
            .padding(16)
        }
        .background(AppColor.surface)
        .navigationBarHidden(true)
    }

    private var filteredDilemmas: [DilemmaSummary] {
        let items = content.more + daySummary
        guard !query.isEmpty else { return items }
        return items.filter { $0.title.localizedCaseInsensitiveContains(query) }
    }

    private var filteredTopics: [LibraryTopic] {
        guard !query.isEmpty else { return content.topics }
        return content.topics.filter { $0.title.localizedCaseInsensitiveContains(query) }
    }

    private var daySummary: [DilemmaSummary] {
        guard let day = content.day else { return [] }
        return [DilemmaSummary(id: day.id, slug: day.slug, title: day.title, category: day.category, votedShortLabel: nil)]
    }
}
