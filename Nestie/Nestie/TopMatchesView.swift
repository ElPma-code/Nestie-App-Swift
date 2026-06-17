//
//  TopMatchesView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct TopMatchesView: View {

    @EnvironmentObject var matchStore: MatchStore

    var body: some View {

        ZStack {

            LinearGradient(
                colors: [
                    Color(hex: "#C4B5E8").opacity(0.8),
                    Color(hex: "#E8A4B8").opacity(0.5),
                    Color(hex: "#FDF8F3")
                ],
                startPoint: .top,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {

                VStack(spacing: 20) {

                    Text("Top Matches")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text(
                        "Generated from matching engine"
                    )
                    .foregroundColor(.gray)

                    ForEach(matchStore.matches.indices, id: \.self) { index in

                        let match = matchStore.matches[index]

                        VStack {

                            HStack {

                                VStack(
                                    alignment: .leading
                                ) {

                                    Text(match.user.name)
                                        .font(.headline)

                                    Text(
                                        match.user.location
                                    )
                                    .font(.caption)
                                    .foregroundColor(.gray)

                                    Text(
                                        match.user.personality.capitalized
                                    )
                                    .font(.caption)
                                }

                                Spacer()

                                Text(
                                    "\(Int(match.score))%"
                                )
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(
                                    Color(hex: "#A8C5A0")
                                )
                            }
                        }
                        .padding()
                        .background(.white)
                        .cornerRadius(20)
                    }
                }
                .padding()
            }
        }
        .navigationBarBackButtonHidden()
    }
}

#Preview {

    TopMatchesView()
        .environmentObject(MatchStore())
}
