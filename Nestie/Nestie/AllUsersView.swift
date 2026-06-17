//
//  AllUsersView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 15/06/26.
//

import SwiftUI

struct AllUsersView: View {

    let users: [DummyUser]

    @State private var searchText = ""

    @State private var selectedLocation = "All"

    var locations: [String] {

        ["All"] +
        Array(
            Set(
                users.map { $0.location }
            )
        ).sorted()
    }

    var filteredUsers: [DummyUser] {

        users.filter { user in

            let matchLocation =
                selectedLocation == "All"
                ||
                user.location == selectedLocation

            let matchSearch =
                searchText.isEmpty
                ||
                user.name.localizedCaseInsensitiveContains(
                    searchText
                )

            return matchLocation && matchSearch
        }
    }

    var body: some View {

        VStack {

            Picker(
                "Location",
                selection: $selectedLocation
            ) {

                ForEach(
                    locations,
                    id: \.self
                ) { location in

                    Text(location)
                        .tag(location)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            List {

                ForEach(
                    filteredUsers,
                    id: \.id
                ) { user in

                    VStack(
                        alignment: .leading,
                        spacing: 6
                    ) {

                        Text(user.name)
                            .font(.headline)

                        Text(
                            "\(user.location) • \(user.gender)"
                        )
                        .font(.caption)
                        .foregroundColor(.gray)

                        Text(
                            "Budget: Rp\(user.budget)"
                        )
                        .font(.caption)

                        Text(
                            "Interests: \(user.interests.joined(separator: ", "))"
                        )
                        .font(.caption2)
                        .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .listStyle(.plain)
        }
        .navigationTitle("All Users")

        .searchable(
            text: $searchText,
            prompt: "Search user..."
        )
    }
}

#Preview {

    NavigationStack {

        AllUsersView(users: [])
    }
}
