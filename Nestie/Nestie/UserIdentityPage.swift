//
//  UserIdentityPage.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

//budget, sleep, cleanliness level, hobby

//bumble vers user identity : name, birthday, location, gender, interest (3), introvert/extro, smoking? (sometimes, i don't smoke, i smoke, i try to quit)
//user preference : age, intro/ekstro/doesn't matter, smoking okay or no, interest, budget, cleanliness level, noise tolerance

//hobby: animals, gardening, festivals, crafts, concert/music, glamour, politics, sports, travel, horror, culinary and food, history, literature/books, weaboo, koreanboo (select 3)

import SwiftUI

struct UserIdentityPage: View {
    @EnvironmentObject var userData: UserData

    let genders = [
        "Female",
        "Male"
    ]

    let personalities = [
        "Introvert",
        "Extrovert"
    ]

    let smokingOptions = [
        "I Don't Smoke",
        "I Smoke",
    ]

    let cleanlinessOptions = [
        "Very Clean",
        "Moderate",
        "Don't Care"
    ]

    let noiseOptions = [
        "Easily Disturbed",
        "Moderate",
        "Don't Care"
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

            ScrollView(showsIndicators: false) {

                VStack(spacing: 24) {

                    // MARK: Profile Picture

                    VStack(spacing: 12) {

                        Circle()
                            .fill(Color(hex: "#C4B5E8").opacity(1))
                            .frame(width: 120, height: 120)
                            .overlay {

                                Image(systemName: "person.fill")
                                    .font(.system(size: 45))
                                    .foregroundColor(.white)
                            }

                        Button("Upload Photo") {

                        }
                        .foregroundColor(Color(hex: "#000000"))
                        .fontWeight(.semibold)
                        
                    }

                    // MARK: Main Card

                    VStack(alignment: .leading, spacing: 20) {

                        Text("Tell us about yourself ✨")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(
                                Color(hex: "#6B54A0")
                            )

                        // Name

                        Group {

                            Text("Full Name")
                                .fontWeight(.medium)

                            TextField(
                                "Enter your name",
                                text:$userData.name
                            )
                            .textFieldStyle(.roundedBorder)
                        }

                        // Birthday

                        Group {

                            Text("Birthday")
                                .fontWeight(.medium)

                            DatePicker(
                                "",
                                selection: $userData.birthday,
                                displayedComponents: .date
                            )
                            .labelsHidden()
                        }

                        // Location

                        Group {

                            Text("Location")
                                .fontWeight(.medium)

                            TextField(
                                "City / Domicile",
                                text: $userData.location
                            )
                            .textFieldStyle(.roundedBorder)
                        }

                        // Gender

                        Group {

                            Text("Gender Identity")
                                .fontWeight(.medium)

                            Picker(
                                "Gender",
                                selection: $userData.gender
                            ) {

                                ForEach(
                                    genders,
                                    id: \.self
                                ) {
                                    Text($0)
                                }
                            }
                            .pickerStyle(.menu)
                        }

                        // Personality

                        Group {

                            Text("Personality")
                                .fontWeight(.medium)

                            Text(
                                "How would you describe yourself?"
                            )
                            .font(.caption)
                            .foregroundColor(.gray)

                            Picker(
                                "",
                                selection: $userData.personality
                            ) {

                                ForEach(
                                    personalities,
                                    id: \.self
                                ) {
                                    Text($0)
                                }
                            }
                            .pickerStyle(.menu)
                        }

                        // Smoking

                        Group {

                            Text("Smoking Frequency")
                                .fontWeight(.medium)

                            Text(
                                "This helps us find roommates with compatible lifestyles."
                            )
                            .font(.caption)
                            .foregroundColor(.gray)

                            Picker(
                                "",
                                selection: $userData.smoking
                            ) {

                                ForEach(
                                    smokingOptions,
                                    id: \.self
                                ) {
                                    Text($0)
                                }
                            }
                            .pickerStyle(.menu)
                        }

                        // Cleanliness

                        Group {

                            Text("Cleanliness Level")
                                .fontWeight(.medium)

                            Text(
                                "How tidy are you in shared spaces?"
                            )
                            .font(.caption)
                            .foregroundColor(.gray)

                            Picker(
                                "",
                                selection: $userData.cleanliness
                            ) {

                                ForEach(
                                    cleanlinessOptions,
                                    id: \.self
                                ) {
                                    Text($0)
                                }
                            }
                            .pickerStyle(.menu)
                        }

                        // Noise

                        Group {

                            Text("Noise Tolerance")
                                .fontWeight(.medium)

                            Text(
                                "How comfortable are you with noise around you?"
                            )
                            .font(.caption)
                            .foregroundColor(.gray)

                            Picker(
                                "",
                                selection: $userData.noiseTolerance
                            ) {

                                ForEach(
                                    noiseOptions,
                                    id: \.self
                                ) {
                                    Text($0)
                                }
                            }
                            .pickerStyle(.menu)
                        }

                        // Budget

                        Group {

                            Text("Monthly Budget")
                                .fontWeight(.medium)

                            TextField(
                                "Example: 1500000",
                                text: $userData.budget
                            )
                            .textFieldStyle(.roundedBorder)
                        }

                        NavigationLink {

                            InterestSelectionPage()

                        } label: {

                            Text("Continue")
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    Color(hex: "#E8A4B8")
                                )
                                .foregroundColor(.white)
                                .cornerRadius(16)
                        }

                    }
                    .padding()
                    .background(.white)
                    .cornerRadius(28)
                    .shadow(
                        color: .black.opacity(0.05),
                        radius: 10
                    )
                    .padding(.horizontal)

                }
                .padding(.vertical)
            }
        }
        .navigationTitle("Your Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {

    NavigationStack {

        UserIdentityPage()
            .environmentObject(UserData())
    }
}
