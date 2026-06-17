import Foundation

struct MatchResponse: Codable {

    let user: String
    let location: String
    let total_matches_found: Int
    let matches: [MatchResult]
}

struct MatchResult: Codable {

    let name: String
    let score: Int
    let shared_interests: Int
    let budget_diff: Int
    let age_diff: Int
}
