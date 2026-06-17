import Foundation

struct UserPreferencesRequest: Codable {

    let cleanliness: String
    let personality: String
    let noise_tolerance: String
    let smoking: String
    let interest_option: String
    let age_option: String
}

struct MatchRequest: Codable {

    let name: String
    let location: String
    let gender: String
    let budget: Int
    let birthday: String
    let interests: [String]
    let personality: String
    let smoking: String
    let cleanliness: String
    let noise_tolerance: String
    let preferences: UserPreferencesRequest
}

class NetworkService {

    static let shared = NetworkService()

    private init() {}
}
