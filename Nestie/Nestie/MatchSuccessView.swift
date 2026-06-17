//
//  MatchSuccessView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct MatchSuccessView: View {

    var body: some View {

        VStack(spacing: 25) {

            Spacer()

            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 100))
                .foregroundColor(.green)

            Text("Matching Complete")
                .font(.title)
                .fontWeight(.bold)

            Text("""
You have reviewed all available matches.
""")
            .multilineTextAlignment(.center)

            NavigationLink {

                TopMatchesView()

            } label: {

                Text("View Top Matches")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        Color(hex: "#E8A4B8")
                    )
                    .foregroundColor(.white)
                    .cornerRadius(16)
            }
            .padding(.horizontal)

            Spacer()
        }
    }
}
