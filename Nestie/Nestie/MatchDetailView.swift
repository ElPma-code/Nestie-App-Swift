//
//  MatchDetailView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct MatchDetailView: View {

    let match: MatchingResult

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                Circle()
                    .fill(
                        Color(hex: "#C4B5E8")
                    )
                    .frame(width: 140, height: 140)

                Text(match.user.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text(match.user.location)
                    .foregroundColor(.gray)

                Text(
                    "\(Int(match.score))% Compatible"
                )
                .font(.title2)
                .foregroundColor(
                    Color(hex: "#A8C5A0")
                )

                Divider()

                VStack(alignment: .leading, spacing: 12) {

                    Text("Personality: \(match.user.personality)")
                    Text("Smoking: \(match.user.smoking)")
                    Text("Cleanliness: \(match.user.cleanliness)")
                    Text("Noise Tolerance: \(match.user.noise_tolerance)")
                    Text("Budget: Rp\(match.user.budget)")
                    Text("Shared Interests: \(match.sharedInterests)")
                    Text("Budget Difference: Rp\(match.budgetDiff)")
                    Text("Age Difference: \(match.ageDiff) years")
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Button {

                } label: {

                    Text("Request Roommate")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            Color(hex: "#E8A4B8")
                        )
                        .foregroundColor(.white)
                        .cornerRadius(16)
                }

                Spacer()
            }
            .padding()
        }
    }
}
