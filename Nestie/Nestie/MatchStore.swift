//
//  MatchStore.swift
//  Nestie
//
//  Created by Elyne Puryatma on 15/06/26.
//

import Foundation
import Combine

class MatchStore: ObservableObject {

    @Published var matches: [MatchingResult] = []
}
