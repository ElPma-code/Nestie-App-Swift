//
//  MatchingEngine.swift
//  Nestie
//
//  Created by Elyne Puryatma on 15/06/26.
//

import Foundation

class MatchingEngine {

    static let shared = MatchingEngine()

    private init() {}
    
    private func normalizePersonalityPreference(_ value: String) -> String {

        switch value {

        case "Introvert":
            return "introvert"

        case "Extrovert":
            return "extrovert"

        default:
            return "either"
        }
    }

    private func normalizeSmokingPreference(_ value: String) -> String {

        switch value {

        case "Not okay with smokers":
            return "i prefer someone who dont smoke"

        default:
            return "i dont mind"
        }
    }

    private func normalizeInterestPreference(_ value: String) -> String {

        switch value {

        case "I prefer someone with similar interests":
            return "share interest"

        default:
            return "dont mind"
        }
    }

    private func normalizeAgePreference(_ value: String) -> String {

        switch value {

        case "I prefer someone around my age":
            return "same age"

        default:
            return "dont mind"
        }
    }

    private func normalizeCleanlinessPreference(_ value: String) -> String {

        switch value {

        case "Similar cleanliness habits":
            return "very clean"

        default:
            return "dont care"
        }
    }

    private func normalizeNoisePreference(_ value: String) -> String {

        switch value {

        case "Similar noise tolerance":
            return "moderate"

        default:
            return "dont care"
        }
    }

    func loadUsers() -> [DummyUser] {

        guard let url = Bundle.main.url(
            forResource: "dummy_users",
            withExtension: "json"
        ) else {

            print("JSON NOT FOUND")
            return []
        }

        do {

            let data = try Data(contentsOf: url)

            let database = try JSONDecoder()
                .decode(UserDatabase.self, from: data)

            print("✅ USERS LOADED:", database.users.count)

            return database.users

        } catch {

            print(error)
            return []
        }
    }
    
    func calculateMatchScore(
        userData: UserData,
        target: DummyUser
    ) -> Double {

        if userData.gender.lowercased() != target.gender.lowercased() {
            return 0
        }

        var score: Double = 0

        let personalityPref =
            normalizePersonalityPreference(
                userData.personalityPreference
            )

        let smokingPref =
            normalizeSmokingPreference(
                userData.smokingPreference
            )

        let interestPref =
            normalizeInterestPreference(
                userData.interestPreference
            )

        let agePref =
            normalizeAgePreference(
                userData.ageOption
            )

        let cleanlinessPref =
            normalizeCleanlinessPreference(
                userData.cleanlinessPreference
            )

        let noisePref =
            normalizeNoisePreference(
                userData.noisePreference
            )

        let userBudget =
            Int(userData.budget) ?? 0

        let userCleanliness =
            normalizeCleanliness(
                userData.cleanliness
            )

        let userNoise =
            normalizeNoise(
                userData.noiseTolerance
            )

        let userSmoking =
            normalizeSmoking(
                userData.smoking
            )

        // MARK: Budget (20)

        let budgetDiff =
            abs(userBudget - target.budget)

        if budgetDiff <= 200000 {

            score += 20

        } else if budgetDiff <= 500000 {

            score += 15

        } else if budgetDiff <= 1000000 {

            score += 10

        } else {

            score += 5
        }

        // MARK: Cleanliness (15)

        let cleanlinessOrder = [
            "very clean": 3,
            "moderate": 2,
            "dont care": 1
        ]

        let uClean =
            cleanlinessOrder[userCleanliness] ?? 2

        let tClean =
            cleanlinessOrder[target.cleanliness] ?? 2

        let cleanDiff =
            abs(uClean - tClean)

        if cleanlinessPref == "dont care" {

            if cleanDiff == 0 {

                score += 15

            } else if cleanDiff == 1 {

                score += 10

            } else {

                score += 5
            }

        } else {

            if tClean >= uClean {

                score += 15

            } else if tClean == uClean - 1 {

                score += 10

            } else {

                score += 5
            }
        }

        // MARK: Personality (15)

        if personalityPref == "either" {

            if userData.personality.lowercased()
                ==
                target.personality.lowercased() {

                score += 15

            } else {

                score += 8
            }

        } else {

            if personalityPref
                ==
                target.personality.lowercased() {

                score += 15

            } else {

                score += 5
            }
        }

        // MARK: Noise (15)

        let noiseOrder = [
            "easily disturbed": 3,
            "moderate": 2,
            "dont care": 1
        ]

        let uNoise =
            noiseOrder[userNoise] ?? 2

        let tNoise =
            noiseOrder[target.noise_tolerance] ?? 2

        let noiseDiff =
            abs(uNoise - tNoise)

        if noisePref == "dont care" {

            if noiseDiff == 0 {

                score += 15

            } else if noiseDiff == 1 {

                score += 10

            } else {

                score += 5
            }

        } else {

            if tNoise <= uNoise {

                score += 15

            } else if tNoise == uNoise + 1 {

                score += 10

            } else {

                score += 5
            }
        }

        // MARK: Smoking (10)

        if smokingPref == "i dont mind" {

            if userSmoking == target.smoking {

                score += 10

            } else {

                score += 5
            }

        } else {

            if target.smoking == "i don't smoke" {

                score += 10
            }
        }

        // MARK: Interests (15)

        let shared =
            Set(userData.interests)
            .intersection(
                Set(target.interests)
            )
            .count

        if interestPref == "dont mind" {

            if shared >= 3 {

                score += 15

            } else if shared == 2 {

                score += 10

            } else if shared == 1 {

                score += 5

            } else {

                score += 2
            }

        } else {

            if shared >= 3 {

                score += 15

            } else if shared == 2 {

                score += 10

            } else if shared == 1 {

                score += 5
            }
        }

        // MARK: Age (10)

        let userAge =
            Calendar.current.dateComponents(
                [.year],
                from: userData.birthday,
                to: Date()
            )
            .year ?? 20

        let targetAge =
            calculateAge(
                from: target.birthday
            )

        let ageDiff =
            abs(userAge - targetAge)

        if ageDiff == 0 {

            score += 10

        } else if ageDiff <= 2 {

            score += 7

        } else if ageDiff <= 4 {

            score += 4

        } else {

            score += agePref == "dont mind" ? 2 : 1
        }

        return score
    }
    
    func calculateUserToUserScore(
        source: DummyUser,
        target: DummyUser
    ) -> Double {

        if source.gender.lowercased()
            != target.gender.lowercased() {

            return 0
        }

        var score: Double = 0

        // MARK: Budget (20)

        let budgetDiff =
            abs(source.budget - target.budget)

        if budgetDiff <= 200000 {

            score += 20

        } else if budgetDiff <= 500000 {

            score += 15

        } else if budgetDiff <= 1000000 {

            score += 10

        } else {

            score += 5
        }

        // MARK: Cleanliness (15)

        let cleanlinessOrder = [
            "very clean": 3,
            "moderate": 2,
            "dont care": 1
        ]

        let sourceClean =
            cleanlinessOrder[source.cleanliness] ?? 2

        let targetClean =
            cleanlinessOrder[target.cleanliness] ?? 2

        let cleanDiff =
            abs(sourceClean - targetClean)

        if source.preference.cleanliness == "dont care" {

            if cleanDiff == 0 {

                score += 15

            } else if cleanDiff == 1 {

                score += 10

            } else {

                score += 5
            }

        } else {

            if targetClean >= sourceClean {

                score += 15

            } else if targetClean == sourceClean - 1 {

                score += 10

            } else {

                score += 5
            }
        }

        // MARK: Personality (15)

        if source.preference.personality == "either" {

            if source.personality
                ==
                target.personality {

                score += 15

            } else {

                score += 8
            }

        } else {

            if source.preference.personality
                ==
                target.personality {

                score += 15

            } else {

                score += 5
            }
        }

        // MARK: Noise (15)

        let noiseOrder = [
            "easily disturbed": 3,
            "moderate": 2,
            "dont care": 1
        ]

        let sourceNoise =
            noiseOrder[source.noise_tolerance] ?? 2

        let targetNoise =
            noiseOrder[target.noise_tolerance] ?? 2

        let noiseDiff =
            abs(sourceNoise - targetNoise)

        if source.preference.noise_tolerance
            ==
            "dont care" {

            if noiseDiff == 0 {

                score += 15

            } else if noiseDiff == 1 {

                score += 10

            } else {

                score += 5
            }

        } else {

            if targetNoise <= sourceNoise {

                score += 15

            } else if targetNoise == sourceNoise + 1 {

                score += 10

            } else {

                score += 5
            }
        }

        // MARK: Smoking (10)

        if source.preference.smoking
            ==
            "i dont mind" {

            if source.smoking
                ==
                target.smoking {

                score += 10

            } else {

                score += 5
            }

        } else {

            if target.smoking
                ==
                "i don't smoke" {

                score += 10
            }
        }

        // MARK: Interests (15)

        let shared =
            Set(source.interests)
            .intersection(
                Set(target.interests)
            )
            .count

        if source.preference.interest_option
            ==
            "dont mind" {

            if shared >= 3 {

                score += 15

            } else if shared == 2 {

                score += 10

            } else if shared == 1 {

                score += 5

            } else {

                score += 2
            }

        } else {

            if shared >= 3 {

                score += 15

            } else if shared == 2 {

                score += 10

            } else if shared == 1 {

                score += 5
            }
        }

        // MARK: Age (10)

        let sourceAge =
            calculateAge(
                from: source.birthday
            )

        let targetAge =
            calculateAge(
                from: target.birthday
            )

        let ageDiff =
            abs(sourceAge - targetAge)

        if ageDiff == 0 {

            score += 10

        } else if ageDiff <= 2 {

            score += 7

        } else if ageDiff <= 4 {

            score += 4

        } else {

            score +=
                source.preference.age_option
                ==
                "dont mind"
                ? 2
                : 1
        }

        return score
    }
    
    func calculateAge(from birthday: String) -> Int {

        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"

        guard let birthDate = formatter.date(from: birthday)
        else { return 20 }

        return Calendar.current.dateComponents(
            [.year],
            from: birthDate,
            to: Date()
        ).year ?? 20
    }
    
    func circularPosition(
        index: Int,
        total: Int,
        radius: Double
    ) -> (Double, Double) {

        let angle =
            (2 * Double.pi * Double(index) / Double(total))
            - Double.pi / 2

        let x =
            0.5 + radius * cos(angle)

        let y =
            0.5 + radius * sin(angle)

        return (x, y)
    }
    
    func findMatches(
        for userData: UserData
    ) -> [MatchingResult] {

        let users = loadUsers()

        let filteredUsers = users.filter {

            $0.location.lowercased()
            == userData.location.lowercased()

            &&

            $0.gender.lowercased()
            == userData.gender.lowercased()
        }

        var matches: [MatchingResult] = []

        for target in filteredUsers {

            let score = calculateMatchScore(
                userData: userData,
                target: target
            )

            if score > 0 {

                let shared = Set(
                    userData.interests
                )
                .intersection(
                    Set(target.interests)
                )
                .count

                let budgetDiff = abs(
                    (Int(userData.budget) ?? 0)
                    -
                    target.budget
                )

                let userAge = Calendar.current
                    .dateComponents(
                        [.year],
                        from: userData.birthday,
                        to: Date()
                    )
                    .year ?? 20

                let ageDiff = abs(
                    userAge
                    -
                    calculateAge(
                        from: target.birthday
                    )
                )

                matches.append(
                    MatchingResult(
                        user: target,
                        score: score,
                        sharedInterests: shared,
                        budgetDiff: budgetDiff,
                        ageDiff: ageDiff
                    )
                )
            }
        }

        matches.sort {

            if $0.score != $1.score {
                return $0.score > $1.score
            }

            if $0.sharedInterests != $1.sharedInterests {
                return $0.sharedInterests > $1.sharedInterests
            }

            return $0.budgetDiff < $1.budgetDiff
        }

        return Array(
            matches.prefix(5)
        )
    }
    
    func generateLocationGraph(
        location: String
    ) -> GraphData {

        let users = loadUsers()
            .filter {

                $0.location.lowercased()
                ==
                location.lowercased()
            }

        var nodes: [GraphNode] = []

        var edges: [GraphEdge] = []

        // MARK: Nodes

        for user in users {

            let age = calculateAge(
                from: user.birthday
            )

            nodes.append(

                GraphNode(
                    id: user.id,
                    name: user.name,
                    gender: user.gender,
                    isUser: false,
                    isTop5: false,
                    rank: nil,
                    personality: user.personality,
                    cleanliness: user.cleanliness,
                    noiseTolerance: user.noise_tolerance,
                    smoking: user.smoking,
                    budget: user.budget,
                    interests: user.interests,
                    age: age,
                    x: 0,
                    y: 0
                )
            )
        }

        // MARK: Edges

        for i in 0..<users.count {

            for j in (i + 1)..<users.count {

                let userA = users[i]

                let userB = users[j]

                // SAME GENDER ONLY
                if userA.gender != userB.gender {

                    continue
                }

                let score =
                    calculateUserToUserScore(
                        source: userA,
                        target: userB
                    )

                if score > 0 {

                    let shared =
                        Set(userA.interests)
                        .intersection(
                            Set(userB.interests)
                        )
                        .count

                    edges.append(

                        GraphEdge(
                            source: userA.id,
                            target: userB.id,
                            weight: score,
                            isTop5: false,
                            sharedInterests: shared
                        )
                    )
                }
            }
        }

        return GraphData(
            nodes: nodes,
            edges: edges
        )
    }
     
    func generateGraph(
        for userData: UserData
    ) -> GraphData {

        let matches = findMatches(
            for: userData
        )

        let top5 = Array(
            matches.prefix(5)
        )

        let userAge = Calendar.current
            .dateComponents(
                [.year],
                from: userData.birthday,
                to: Date()
            )
            .year ?? 20

        let userNodeID =
            "user_" +
            userData.name
                .lowercased()
                .replacingOccurrences(
                    of: " ",
                    with: "_"
                )

        let userNode = GraphNode(
            id: userNodeID,
            name: userData.name,
            gender: userData.gender,
            isUser: true,
            isTop5: false,
            rank: nil,
            personality: userData.personality,
            cleanliness: userData.cleanliness,
            noiseTolerance: userData.noiseTolerance,
            smoking: userData.smoking,
            budget: Int(userData.budget) ?? 0,
            interests: userData.interests,
            age: userAge,
            x: 0.5,
            y: 0.5
        )

        var nodes: [GraphNode] = [
            userNode
        ]

        var edges: [GraphEdge] = []

        return GraphData(
            nodes: nodes,
            edges: edges
        )
    }
}

private func normalizeCleanliness(_ value: String) -> String {

    switch value {

    case "Very Clean":
        return "very clean"

    case "Moderate":
        return "moderate"

    default:
        return "dont care"
    }
}

private func normalizeNoise(_ value: String) -> String {

    switch value {

    case "Easily Disturbed":
        return "easily disturbed"

    case "Moderate":
        return "moderate"

    default:
        return "dont care"
    }
}

private func normalizeSmoking(_ value: String) -> String {

    switch value {

    case "I Don't Smoke":
        return "i don't smoke"

    default:
        return "i smoke"
    }
}
