//
//  MatchCard.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct MatchCard: View {

    let match: MatchingResult

    var body: some View {

        HStack(spacing: 15) {

            Circle()
                .fill(
                    Color(hex: "#C4B5E8")
                )
                .frame(width: 70, height: 70)

            VStack(
                alignment: .leading,
                spacing: 6
            ) {

                Text(match.user.name)
                    .font(.headline)

                Text(match.user.personality.capitalized)
                    .font(.caption)
                    .foregroundColor(.gray)

                Text(match.user.location)
                    .font(.caption2)
                    .foregroundColor(.gray)
            }

            Spacer()

            Text("\(Int(match.score))%")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(
                    Color(hex: "#A8C5A0")
                )
        }
        .padding()
        .background(.white)
        .cornerRadius(20)
        .shadow(
            color: .black.opacity(0.05),
            radius: 5
        )
    }
}
