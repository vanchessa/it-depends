import Foundation

@MainActor
final class ContentStore: ObservableObject {
    @Published private(set) var day: Dilemma?
    @Published private(set) var more: [DilemmaSummary] = []
    @Published private(set) var topics: [LibraryTopic] = []
    @Published private(set) var topicDetails: [String: TopicDetail] = [:]
    @Published private(set) var isLoading = false
    @Published private(set) var loadFailed = false
    @Published private(set) var savedPractices: [SavedPractice] = []
    @Published var toast: String?
    @Published private(set) var dayVoteRevision = 0

    private var dilemmas: [String: Dilemma] = [:]
    private let practicesKey = "saved_practices"

    init() {
        if let data = UserDefaults.standard.data(forKey: practicesKey),
           let stored = try? JSONDecoder().decode([SavedPractice].self, from: data) {
            savedPractices = stored
        }
    }

    func load() async {
        isLoading = day == nil
        loadFailed = false
        do {
            let payload = try await ContentAPI.dilemmas(
                on: ContentAPI.today(),
                deviceId: DeviceIdentity.id
            )
            day = payload.day
            more = payload.dilemmas
            if let day = payload.day {
                dilemmas[day.slug] = day
            }
            isLoading = false
            await collectTopics()
        } catch {
            isLoading = false
            loadFailed = day == nil
        }
    }

    func dilemma(slug: String) async -> Dilemma? {
        if let cached = dilemmas[slug], cached.votedOption != nil || cached.review != nil {
            return cached
        }
        do {
            let loaded = try await ContentAPI.dilemma(slug: slug, deviceId: DeviceIdentity.id)
            dilemmas[slug] = loaded
            return loaded
        } catch {
            return dilemmas[slug]
        }
    }

    func vote(slug: String, optionId: String) async -> Dilemma? {
        do {
            let voted = try await ContentAPI.vote(
                slug: slug,
                optionId: optionId,
                deviceId: DeviceIdentity.id
            )
            dilemmas[slug] = voted
            if day?.slug == slug {
                day = voted
            }
            if let index = more.firstIndex(where: { $0.slug == slug }) {
                let previous = more[index]
                let short = voted.options.first { $0.id == voted.votedOption }?.shortLabel
                more[index] = DilemmaSummary(
                    id: previous.id,
                    slug: previous.slug,
                    title: previous.title,
                    category: previous.category,
                    votedShortLabel: short
                )
            }
            remember(voted.topic)
            return voted
        } catch {
            toast = Chrome.offlineVote
            return nil
        }
    }

    func topic(idOrSlug: String) async -> TopicDetail? {
        if let cached = topicDetails[idOrSlug] {
            return cached
        }
        do {
            let loaded = try await ContentAPI.topic(idOrSlug: idOrSlug)
            topicDetails[loaded.id] = loaded
            topicDetails[loaded.slug] = loaded
            return loaded
        } catch {
            return nil
        }
    }

    func randomUnread(excluding slug: String) -> DilemmaSummary? {
        var pending = more.filter { $0.votedShortLabel == nil && $0.slug != slug }
        if let day, day.slug != slug, day.votedOption == nil {
            pending.append(
                DilemmaSummary(
                    id: day.id,
                    slug: day.slug,
                    title: day.title,
                    category: day.category,
                    votedShortLabel: nil
                )
            )
        }
        return pending.randomElement()
    }

    func savePractice(id: String, title: String, pitch: String) {
        guard !savedPractices.contains(where: { $0.id == id }) else {
            toast = Chrome.alreadySaved
            return
        }
        savedPractices.insert(SavedPractice(id: id, title: title, pitch: pitch), at: 0)
        if let data = try? JSONEncoder().encode(savedPractices) {
            UserDefaults.standard.set(data, forKey: practicesKey)
        }
    }

    func resetDayChoice() async {
        guard let current = day, current.votedOption != nil else {
            toast = Chrome.dayNotChosen
            return
        }
        do {
            try await ContentAPI.resetDayVote(deviceId: DeviceIdentity.id)
        } catch {
            toast = Chrome.dayResetFailed
            return
        }
        dilemmas.removeValue(forKey: current.slug)
        day = Dilemma(
            id: current.id,
            slug: current.slug,
            title: current.title,
            category: current.category,
            contextShown: current.contextShown,
            situation: current.situation,
            question: current.question,
            topic: current.topic,
            options: current.options,
            votedOption: nil,
            results: nil,
            review: nil
        )
        dayVoteRevision += 1
        toast = Chrome.dayChoiceReset
        await load()
    }

    func isSaved(_ id: String) -> Bool {
        savedPractices.contains { $0.id == id }
    }

    private func collectTopics() async {
        let slugs = ([day?.slug].compactMap { $0 } + more.map(\.slug)).uniqued()
        var found: [LibraryTopic] = []
        for slug in slugs {
            let loaded: Dilemma?
            if let cached = dilemmas[slug] {
                loaded = cached
            } else {
                loaded = try? await ContentAPI.dilemma(slug: slug, deviceId: DeviceIdentity.id)
            }
            if let loaded {
                dilemmas[slug] = loaded
                if let topic = loaded.topic, !found.contains(where: { $0.id == topic.id }) {
                    found.append(LibraryTopic(
                        id: topic.id,
                        slug: topic.slug,
                        title: topic.title,
                        category: loaded.category
                    ))
                }
            }
        }
        topics = found
    }

    private func remember(_ topic: LinkedTopic?) {
        guard let topic, !topics.contains(where: { $0.id == topic.id }) else { return }
        topics.append(LibraryTopic(id: topic.id, slug: topic.slug, title: topic.title, category: day?.category))
    }
}

private extension Array where Element: Hashable {
    func uniqued() -> [Element] {
        var seen = Set<Element>()
        return filter { seen.insert($0).inserted }
    }
}
