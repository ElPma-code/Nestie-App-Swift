//
//  DummyUser.swift
//  Nestie
//
//  Created by Elyne Puryatma on 15/06/26.
//

import Foundation

struct UserDatabase: Codable {
    let users: [DummyUser]
}

struct Preference: Codable {
    let budget_diff: Int
    let cleanliness: String
    let personality: String
    let noise_tolerance: String
    let smoking: String
    let interest_option: String
    let age_option: String
}

struct DummyUser: Codable {

    let id: String
    let name: String
    let birthday: String

    let location: String
    let gender: String

    let interests: [String]

    let personality: String
    let smoking: String

    let cleanliness: String
    let noise_tolerance: String

    let budget: Int

    let preference: Preference
}
