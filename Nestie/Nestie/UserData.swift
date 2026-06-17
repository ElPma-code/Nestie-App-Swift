//
//  UserData.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import Foundation
import Combine

class UserData: ObservableObject {

    @Published var name = ""

    @Published var birthday = Date()

    @Published var location = ""

    @Published var gender = ""

    @Published var personality = ""

    @Published var smoking = ""

    @Published var cleanliness = ""

    @Published var noiseTolerance = ""

    @Published var budget = ""

    @Published var interests: [String] = []

    // roommate preferences

    @Published var ageOption = ""

    @Published var personalityPreference = ""

    @Published var smokingPreference = ""

    @Published var interestPreference = ""

    @Published var budgetRange = ""

    @Published var cleanlinessPreference = ""

    @Published var noisePreference = ""
}
