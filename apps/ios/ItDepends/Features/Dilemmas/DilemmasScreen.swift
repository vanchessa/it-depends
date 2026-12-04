import SwiftUI

struct DilemmasScreen: View {
    let title: String
    @ObservedObject var content: ContentStore
    @State private var path = NavigationPath()
    @State private var pendingChoice: String?

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    if content.isLoading {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                    } else if content.loadFailed {
                        StatusMessage(text: Chrome.loadFailed)
                    } else if let day = content.day {
                        DayDilemmaCard(dilemma: day, selectedOption: pendingChoice) { option in
                            choose(option, in: day)
                        }
                        if day.votedOption != nil {
                            SecondaryButton(title: Chrome.breakdown) {
                                path.append(ContentRoute.review(day.slug))
                            }
                        }
                        moreSection
                    }
                }
                .padding(16)
            }
            .background(AppColor.surface)
            .refreshable { await content.load() }
            .navigationDestination(for: ContentRoute.self) { route in
                destination(route)
            }
            .navigationBarHidden(true)
        }
        .task { await content.load() }
        .onChange(of: content.dayVoteRevision) { _, _ in
            path = NavigationPath()
            pendingChoice = nil
        }
    }

    private var header: some View {
        HStack(alignment: .center, spacing: 12) {
            ScreenTitle(text: title)
            HeaderIconButton(systemName: "magnifyingglass", accessibilityLabel: Chrome.search) {
                path.append(ContentRoute.search)
            }
        }
    }

    private var moreSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            DilemmaSectionHeader(title: Chrome.more, actionTitle: Chrome.all(content.more.count)) {
                path.append(ContentRoute.allDilemmas)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 12) {
                    ForEach(content.more) { item in
                        MoreDilemmaCard(
                            title: item.title,
                            category: item.category,
                            votedLabel: item.votedShortLabel
                        ) {
                            open(item)
                        }
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func destination(_ route: ContentRoute) -> some View {
        switch route {
        case .dilemma(let slug):
            DilemmaDetailScreen(slug: slug, content: content, path: $path)
        case .review(let slug):
            DilemmaReviewScreen(slug: slug, content: content, path: $path)
        case .allDilemmas:
            AllDilemmasScreen(content: content, path: $path)
        case .topic(let id):
            TopicScreen(idOrSlug: id, content: content)
        case .search:
            SearchScreen(content: content, path: $path)
        case .story(let slug):
            StoryReaderScreen(slug: slug, content: content, path: $path)
        case .practice(let slug):
            PracticeReaderScreen(slug: slug, content: content, path: $path)
        }
    }

    private func open(_ item: DilemmaSummary) {
        if item.votedShortLabel != nil {
            path.append(ContentRoute.review(item.slug))
        } else {
            path.append(ContentRoute.dilemma(item.slug))
        }
    }

    private func choose(_ option: DilemmaOption, in dilemma: Dilemma) {
        guard dilemma.votedOption == nil, pendingChoice == nil else {
            if dilemma.votedOption != nil {
                content.toast = Chrome.choiceMade
            }
            return
        }
        pendingChoice = option.id
        Task {
            try? await Task.sleep(for: .milliseconds(300))
            if await content.vote(slug: dilemma.slug, optionId: option.id) != nil {
                path.append(ContentRoute.review(dilemma.slug))
            }
            pendingChoice = nil
        }
    }
}
