import Foundation

enum ContentAPI {
    static let base = URL(string: "https://it-depends-api-dev-76bl.onrender.com")!

    static func dilemmas(on day: String, deviceId: String) async throws -> DilemmaListPayload {
        try await get(path: "/dilemmas", query: [
            "lang": AppLanguage.code,
            "date": day,
            "deviceId": deviceId,
        ])
    }

    static func dilemma(slug: String, deviceId: String) async throws -> Dilemma {
        try await get(path: "/dilemmas/\(slug)", query: [
            "lang": AppLanguage.code,
            "deviceId": deviceId,
        ])
    }

    static func vote(slug: String, optionId: String, deviceId: String) async throws -> Dilemma {
        var request = URLRequest(url: base.appending(path: "/dilemmas/\(slug)/votes"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode([
            "deviceId": deviceId,
            "optionId": optionId,
            "lang": AppLanguage.code,
        ])
        let (data, response) = try await URLSession.shared.data(for: request)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        if status == 409 {
            return try await dilemma(slug: slug, deviceId: deviceId)
        }
        guard (200..<300).contains(status) else {
            throw ContentError.unavailable
        }
        return try JSONDecoder().decode(Dilemma.self, from: data)
    }

    static func resetDayVote(deviceId: String) async throws {
        var components = URLComponents(
            url: base.appending(path: "/dilemmas/day/votes"),
            resolvingAgainstBaseURL: false
        )
        components?.queryItems = [
            URLQueryItem(name: "lang", value: AppLanguage.code),
            URLQueryItem(name: "date", value: today()),
            URLQueryItem(name: "deviceId", value: deviceId),
        ]
        guard let url = components?.url else { throw ContentError.unavailable }
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode([
            "deviceId": deviceId,
            "lang": AppLanguage.code,
            "date": today(),
        ])
        let (_, response) = try await URLSession.shared.data(for: request)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        guard (200..<300).contains(status) else { throw ContentError.unavailable }
    }

    static func topic(idOrSlug: String) async throws -> TopicDetail {
        try await get(path: "/topics/\(idOrSlug)", query: ["lang": AppLanguage.code])
    }

    static func today() -> String {
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = .current
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: Date())
    }

    private static func get<T: Decodable>(path: String, query: [String: String]) async throws -> T {
        var components = URLComponents(url: base.appending(path: path), resolvingAgainstBaseURL: false)
        components?.queryItems = query.map { URLQueryItem(name: $0.key, value: $0.value) }
        guard let url = components?.url else { throw ContentError.unavailable }
        let (data, response) = try await URLSession.shared.data(from: url)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0
        guard (200..<300).contains(status) else { throw ContentError.unavailable }
        return try JSONDecoder().decode(T.self, from: data)
    }
}

enum ContentError: Error {
    case unavailable
}

enum DeviceIdentity {
    static var id: String {
        let key = "device_id"
        if let existing = UserDefaults.standard.string(forKey: key) {
            return existing
        }
        let created = UUID().uuidString.lowercased()
        UserDefaults.standard.set(created, forKey: key)
        return created
    }
}
