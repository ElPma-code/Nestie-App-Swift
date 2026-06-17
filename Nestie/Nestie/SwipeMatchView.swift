//
//  SwipeMatchView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct SwipeMatchView: View {

    @EnvironmentObject var matchStore: MatchStore

    @State private var currentIndex = 0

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

            if currentIndex < matchStore.matches.count {

                let match = matchStore.matches[currentIndex]

                VStack(spacing: 25) {

                    Spacer()

                    RoundedRectangle(cornerRadius: 30)
                        .fill(.white)
                        .frame(height: 500)
                        .overlay {

                            VStack(spacing: 20) {

                                Circle()
                                    .fill(Color(hex: "#C4B5E8"))
                                    .frame(width: 120, height: 120)

                                Text(match.user.name)
                                    .font(.title)
                                    .fontWeight(.bold)

                                Text(match.user.location)
                                    .foregroundColor(.gray)

                                Text(match.user.personality.capitalized)

                                Text(
                                    "\(Int(match.score))% Compatible"
                                )
                                .font(.title2)
                                .foregroundColor(
                                    Color(hex: "#A8C5A0")
                                )
                            }
                            .padding()
                        }

                    HStack(spacing: 40) {

                        Button {

                            currentIndex += 1

                        } label: {

                            Image(systemName: "xmark")
                                .font(.system(size: 35))
                                .foregroundColor(.white)
                                .frame(width: 80, height: 80)
                                .background(Color.red)
                                .clipShape(Circle())
                        }

                        Button {

                            currentIndex += 1

                        } label: {

                            Image(systemName: "heart.fill")
                                .font(.system(size: 35))
                                .foregroundColor(.white)
                                .frame(width: 80, height: 80)
                                .background(
                                    Color(hex: "#A8C5A0")
                                )
                                .clipShape(Circle())
                        }
                    }

                    Spacer()
                }
                .padding()

            } else {

                MatchSuccessView()
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {

    SwipeMatchView()
        .environmentObject(MatchStore())
}
