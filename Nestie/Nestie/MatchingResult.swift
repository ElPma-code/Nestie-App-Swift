import Foundation

struct MatchingResult: Identifiable {

    let id = UUID()

    let user: DummyUser

    let score: Double

    let sharedInterests: Int

    let budgetDiff: Int

    let ageDiff: Int
}
