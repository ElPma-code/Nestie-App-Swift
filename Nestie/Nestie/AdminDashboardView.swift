//
//  AdminDashboardView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

//graf, kalkulasi, database full (ada yang tabel/sps, graf khusus untuk yang sedomisili aja-connected graph) #yang top 5 opacity 1, yang lain opacity 0.5
//hasil pemrograman python yang di visualisasikan (no code)

import SwiftUI

struct AdminDashboardView: View {

    @State private var users: [DummyUser] = []

    var maleCount: Int {

        users.filter {

            $0.gender.lowercased() == "male"

        }.count

    }

    var femaleCount: Int {

        users.filter {

            $0.gender.lowercased() == "female"

        }.count

    }

    var bandungCount: Int {

        users.filter {

            $0.location == "Bandung"

        }.count

    }

    var jakartaCount: Int {

        users.filter {

            $0.location == "Jakarta"

        }.count

    }

    var surabayaCount: Int {

        users.filter {

            $0.location == "Surabaya"

        }.count

    }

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

                    Text("Admin Dashboard 📊")

                        .font(.largeTitle)

                        .fontWeight(.bold)

                    Text("Nestie Database Analytics")

                        .foregroundColor(.gray)

                    // MARK: Main Stats

                    HStack {

                        DashboardCard(

                            title: "Users",

                            value: "\(users.count)",

                            icon: "person.3.fill"

                        )

                        DashboardCard(

                            title: "Locations",

                            value: "3",

                            icon: "location.fill"

                        )

                    }

                    HStack {

                        DashboardCard(

                            title: "Male",

                            value: "\(maleCount)",

                            icon: "person.fill"

                        )

                        DashboardCard(

                            title: "Female",

                            value: "\(femaleCount)",

                            icon: "person.fill"

                        )

                    }

                    // MARK: Graph Placeholder

                    VStack(alignment: .leading, spacing: 15) {

                        Text("Graph Visualization")

                            .font(.headline)

                        NavigationLink {

                            GraphVisualizationView()

                        } label: {

                            RoundedRectangle(cornerRadius: 20)
                                .fill(.white)
                                .frame(height: 250)
                                .overlay {

                                    VStack(spacing: 12) {

                                        Image(
                                            systemName:
                                            "point.3.connected.trianglepath.dotted"
                                        )
                                        .font(.system(size: 50))
                                        .foregroundColor(
                                            Color(hex: "#6B54A0")
                                        )

                                        Text("Open Interactive Graph")
                                            .fontWeight(.semibold)

                                        Text(
                                            "Tap to explore connections"
                                        )
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                    }
                                }
                        }

                    }

                    // MARK: Users Per Location

                    VStack(alignment: .leading, spacing: 15) {

                        Text("Users Per Location")

                            .font(.headline)

                        ConnectionRow(

                            users: "Bandung",

                            score: "\(bandungCount)"

                        )

                        ConnectionRow(

                            users: "Jakarta",

                            score: "\(jakartaCount)"

                        )

                        ConnectionRow(

                            users: "Surabaya",

                            score: "\(surabayaCount)"

                        )

                    }

                    .padding()

                    .background(.white)

                    .cornerRadius(20)

                    // MARK: User Database

                    VStack(alignment: .leading, spacing: 15) {

                        HStack {

                            Text("Database Preview")
                                .font(.headline)

                            Spacer()

                            NavigationLink {

                                AllUsersView(
                                    users: users
                                )

                            } label: {

                                Text("See All")
                                    .font(.caption)
                                    .fontWeight(.bold)
                            }
                        }

                        ForEach(users.prefix(10), id: \.id) { user in

                            HStack {

                                VStack(

                                    alignment: .leading

                                ) {

                                    Text(user.name)

                                        .fontWeight(.semibold)

                                    Text(

                                        "\(user.location) • \(user.gender)"

                                    )

                                    .font(.caption)

                                    .foregroundColor(.gray)

                                }

                                Spacer()

                                Text(

                                    "Rp\(user.budget)"

                                )

                                .font(.caption)

                            }

                            .padding()

                            .background(

                                Color(hex: "#FDF8F3")

                            )

                            .cornerRadius(15)

                        }

                    }

                    .padding()

                    .background(.white)

                    .cornerRadius(20)

                }

                .padding()

            }
            
            

        }

        .onAppear {
            
            print("ADMIN OPENED")
            users = MatchingEngine.shared.loadUsers()
            
            let graph =
                MatchingEngine.shared
                    .generateLocationGraph(
                        location: "Bandung"
                    )

            print("GRAPH NODES:", graph.nodes.count)
            print("GRAPH EDGES:", graph.edges.count)

        }

    }

}

#Preview {

    NavigationStack {

        AdminDashboardView()

    }

}
