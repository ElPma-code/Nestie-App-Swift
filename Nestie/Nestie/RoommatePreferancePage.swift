//
//  RoommatePreferancePage.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

//user preference : age, intro/ekstro/doesn't matter, smoking okay or no, interest same interest or don't mind, budget (range budget difference), cleanliness level, noise tolerance

//hobby: animals, gardening, festivals, crafts, concert/music, glamour, politics, sports, travel, horror, culinary and food, history, literature/books, weaboo, koreanboo (select 3)


import SwiftUI

struct RoommatePreferancePage: View {
    @EnvironmentObject var userData: UserData

    @State private var agePreference = ""
    @State private var personalityPreference = ""
    @State private var smokingPreference = ""
    @State private var interestPreference = ""
    @State private var budgetTolerance = ""
    @State private var cleanlinessPreference = ""
    @State private var noisePreference = ""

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

                    VStack(alignment: .leading, spacing: 20) {

                        Text("Roommate Preferences 👯‍♀️")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(
                                Color(hex: "#6B54A0")
                            )

                        Text("Tell us what kind of roommate you're comfortable living with.")
                            .font(.caption)
                            .foregroundColor(.gray)

                        // AGE

                        PreferenceSection(
                            title: "Age",
                            selection: $agePreference,
                            options: [
                                "I prefer someone around my age",
                                "I don't mind"
                            ]
                        )

                        // PERSONALITY

                        PreferenceSection(
                            title: "Personality",
                            selection: $personalityPreference,
                            options: [
                                "Introvert",
                                "Extrovert",
                                "Doesn't Matter"
                            ]
                        )

                        // SMOKING

                        PreferenceSection(
                            title: "Smoking",
                            selection: $smokingPreference,
                            options: [
                                "Okay with smokers",
                                "Not okay with smokers"
                            ]
                        )

                        // INTEREST

                        PreferenceSection(
                            title: "Shared Interests",
                            selection: $interestPreference,
                            options: [
                                "I prefer someone with similar interests",
                                "I don't mind"
                            ]
                        )

                        // BUDGET

                        VStack(alignment: .leading, spacing: 10) {

                            Text("Budget Difference Tolerance")
                                .fontWeight(.semibold)

                            Text(
                                "How much budget difference are you comfortable with?"
                            )
                            .font(.caption)
                            .foregroundColor(.gray)

                            TextField(
                                "Example: 500000",
                                text: $budgetTolerance
                            )
                            .keyboardType(.numberPad)
                            .textFieldStyle(.roundedBorder)
                        }

                        // CLEANLINESS

                        PreferenceSection(
                            title: "Cleanliness",
                            selection: $cleanlinessPreference,
                            options: [
                                "Similar cleanliness habits",
                                "I don't mind"
                            ]
                        )

                        // NOISE

                        PreferenceSection(
                            title: "Noise Tolerance",
                            selection: $noisePreference,
                            options: [
                                "Similar noise tolerance",
                                "I don't mind"
                            ]
                        )

                        NavigationLink {

                            MatchingLoadingView()
                                .environmentObject(userData)

                        } label: {

                            Text("Find My Nestie 💖")
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    Color(hex: "#E8A4B8")
                                )
                                .foregroundColor(.white)
                                .cornerRadius(16)
                        }
                        .simultaneousGesture(
                            TapGesture()
                                .onEnded {

                                    userData.ageOption =
                                        agePreference

                                    userData.personalityPreference =
                                        personalityPreference

                                    userData.smokingPreference =
                                        smokingPreference

                                    userData.interestPreference =
                                        interestPreference

                                    userData.budgetRange =
                                        budgetTolerance

                                    userData.cleanlinessPreference =
                                        cleanlinessPreference

                                    userData.noisePreference =
                                        noisePreference
                                }
                        )
                    }
                    .padding()
                    .background(.white)
                    .cornerRadius(28)
                    .shadow(
                        color: .black.opacity(0.05),
                        radius: 10
                    )
                    .padding()

                }
            }
        }
        .onAppear {

            agePreference =
                userData.ageOption

            personalityPreference =
                userData.personalityPreference

            smokingPreference =
                userData.smokingPreference

            interestPreference =
                userData.interestPreference

            budgetTolerance =
                userData.budgetRange

            cleanlinessPreference =
                userData.cleanlinessPreference

            noisePreference =
                userData.noisePreference
        }
        .navigationTitle("Preferences")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RoommatePreferancePage()
    }
}
