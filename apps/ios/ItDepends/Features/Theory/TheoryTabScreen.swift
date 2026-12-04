import SwiftUI

struct TheoryTabScreen: View {
    let title: String
    @ObservedObject var content: ContentStore
    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    ScreenTitle(text: title)
                    if !categories.isEmpty {
                        DilemmaSectionHeader(title: Chrome.categories)
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                            ForEach(categories, id: \.name) { category in
                                TopicCategoryCard(name: category.name, count: category.count) {
                                    if let topic = content.topics.first(where: { $0.category == category.name }) {
                                        path.append(ContentRoute.topic(topic.slug))
                                    }
                                }
                            }
                        }
                    }
                    if !content.topics.isEmpty {
                        DilemmaSectionHeader(title: Chrome.touched)
                        ForEach(content.topics) { topic in
                            TheoryLinkRow(title: topic.title) {
                                path.append(ContentRoute.topic(topic.slug))
                            }
                        }
                    } else if content.isLoading {
                        ProgressView()
                    }
                }
                .padding(16)
            }
            .background(AppColor.surface)
            .navigationDestination(for: ContentRoute.self) { route in
                if case .topic(let id) = route {
                    TopicScreen(idOrSlug: id, content: content)
                }
            }
            .navigationBarHidden(true)
        }
    }

    private var categories: [(name: String, count: Int)] {
        let names = content.topics.compactMap(\.category)
        let source = names.isEmpty ? dilemmaCategories : names
        return Dictionary(grouping: source, by: { $0 })
            .map { (name: $0.key, count: $0.value.count) }
            .sorted { $0.name < $1.name }
    }

    private var dilemmaCategories: [String] {
        content.more.compactMap(\.category) + [content.day?.category].compactMap { $0 }
    }
}
