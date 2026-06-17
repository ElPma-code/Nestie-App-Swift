//
//  GraphModels.swift
//  Nestie
//
//  Created by Elyne Puryatma on 15/06/26.
//

import Foundation

struct GraphNode: Identifiable {

    let id: String

    let name: String

    let gender: String

    let isUser: Bool

    let isTop5: Bool

    let rank: Int?

    let personality: String

    let cleanliness: String

    let noiseTolerance: String

    let smoking: String

    let budget: Int

    let interests: [String]

    let age: Int

    let x: Double

    let y: Double
}

struct GraphEdge: Identifiable {

    let id = UUID()

    let source: String

    let target: String

    let weight: Double

    let isTop5: Bool

    let sharedInterests: Int
}

struct GraphData {

    let nodes: [GraphNode]

    let edges: [GraphEdge]
}
