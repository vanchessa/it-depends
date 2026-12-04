import Foundation

struct DilemmaListPayload: Decodable {
    let total: Int
    let day: Dilemma?
    let dilemmas: [DilemmaSummary]
}

struct DilemmaSummary: Decodable, Identifiable, Hashable {
    let id: String
    let slug: String
    let title: String
    let category: String?
    let votedShortLabel: String?
}

struct Dilemma: Decodable, Identifiable {
    let id: String
    let slug: String
    let title: String
    let category: String?
    let contextShown: [String]
    let situation: [String]
    let question: String
    let topic: LinkedTopic?
    let options: [DilemmaOption]
    let votedOption: String?
    let results: VoteResults?
    let review: DilemmaReview?
}

struct LinkedTopic: Decodable, Identifiable, Hashable {
    let id: String
    let slug: String
    let title: String
}

struct LibraryTopic: Identifiable, Hashable {
    let id: String
    let slug: String
    let title: String
    let category: String?
}

struct DilemmaOption: Decodable, Identifiable, Hashable {
    let id: String
    let label: String
    let cost: String
    let shortLabel: String
}

struct VoteResults: Decodable {
    let total: Int
    let threshold: Int
    let aboveThreshold: Bool
    let percents: VotePercents?
    let sameAsYou: Int?
}

struct VotePercents: Decodable {
    let a: Int
    let b: Int

    func value(for option: String) -> Int {
        option == "b" ? b : a
    }
}

struct DilemmaReview: Decodable {
    let reaction: String
    let dependsOn: String?
    let behind: [BehindOption]
    let contextHint: String?
    let story: DocStory
    let practicePitch: String?
    let practiceTitle: String?
    let bridgeText: String?
}

struct BehindOption: Decodable, Identifiable {
    let id: String
    let label: String
    let behind: String
    let yours: Bool
}

struct DocStory: Decodable {
    let paragraphs: [String]
    let punchline: String
}

struct TopicDetail: Decodable, Identifiable {
    let id: String
    let slug: String
    let readTimeMin: Int
    let category: TopicCategory?
    let title: String
    let teaser: String
    let story: DocStory
    let guide: TopicGuide
}

struct TopicCategory: Decodable, Hashable {
    let key: String
    let name: String
}

struct TopicGuide: Decodable {
    let what: String
    let helpsWhen: String
    let notWhen: String
    let mistakes: String
    let patterns: [String]

    enum CodingKeys: String, CodingKey {
        case what
        case helpsWhen = "helps_when"
        case notWhen = "not_when"
        case mistakes
        case patterns
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        what = try container.decodeIfPresent(String.self, forKey: .what) ?? ""
        helpsWhen = try container.decodeIfPresent(String.self, forKey: .helpsWhen) ?? ""
        notWhen = try container.decodeIfPresent(String.self, forKey: .notWhen) ?? ""
        mistakes = try container.decodeIfPresent(String.self, forKey: .mistakes) ?? ""
        patterns = try container.decodeIfPresent([String].self, forKey: .patterns) ?? []
    }
}

struct SavedPractice: Codable, Identifiable, Hashable {
    let id: String
    let title: String
    let pitch: String
}

enum ContentRoute: Hashable {
    case dilemma(String)
    case review(String)
    case allDilemmas
    case topic(String)
    case search
    case story(String)
    case practice(String)
}
