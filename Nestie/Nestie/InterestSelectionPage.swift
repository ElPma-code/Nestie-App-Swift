//
//  InterestSelectionPage.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct InterestSelectionPage: View {
    @EnvironmentObject var userData: UserData

    @State private var selectedInterests: [String] = []

    let interests = [
        ("🫎 Animals", "animals"),
        ("🪴 Gardening", "gardening"),
        ("🎊 Festivals", "festivals"),
        ("🧵 Crafts", "crafts"),
        ("🎸 Concert/Music", "concert/music"),
        ("🤑 Glamour", "glamour"),
        ("👨‍⚖️ Politics", "politics"),
        ("🎾 Sports", "sports"),
        ("🏕️ Travel", "travel"),
        ("👻 Horror", "horror"),
        ("🍛 Culinary & Food", "culinary and food"),
        ("🏛️ History", "history"),
        ("📚 Literature/Books", "literature/books"),
        ("🇯🇵 Weaboo", "weaboo"),
        ("🇰🇷 Koreanboo", "koreanboo")
    ]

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

                VStack(spacing: 25) {

                    VStack(spacing: 8) {

                        Text("Your Interests 💖")
                            .font(.title)
                            .fontWeight(.bold)

                        Text("Choose up to 3 interests")
                            .foregroundColor(.gray)

                        Text("\(selectedInterests.count)/3 Selected")
                            .fontWeight(.semibold)
                            .foregroundColor(
                                Color(hex: "#6B54A0")
                            )
                    }

                    VStack(alignment: .leading) {

                        LazyVGrid(
                            columns: [
                                GridItem(.adaptive(minimum: 140))
                            ],
                            spacing: 12
                        ) {

                            ForEach(interests, id: \.1) { interest in

                                InterestChip(
                                    title: interest.0,
                                    isSelected: selectedInterests.contains(interest.1)
                                )
                                .onTapGesture {

                                    if selectedInterests.contains(interest.1) {

                                        selectedInterests.removeAll {
                                            $0 == interest.1
                                        }

                                    } else {

                                        if selectedInterests.count < 3 {

                                            selectedInterests.append(interest.1)
                                        }
                                    }

                                    userData.interests = selectedInterests
                                }
                            }
                        }
                    }
                    .padding()

                    NavigationLink {

                        RoommatePreferancePage()
                            .environmentObject(userData)

                    } label: {

                        Text("Continue")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                selectedInterests.count == 3
                                ? Color(hex: "#E8A4B8")
                                : Color.gray.opacity(0.4)
                            )
                            .foregroundColor(.white)
                            .cornerRadius(16)
                    }
                    .disabled(selectedInterests.count != 3)

                }
                .padding()
            }
        }
        .onAppear {

            selectedInterests = userData.interests
        }
        .navigationTitle("Interests")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {

    NavigationStack {

        InterestSelectionPage()
    }
}
