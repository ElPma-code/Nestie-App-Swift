//
//  GraphVisualizationView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 15/06/26.
//

import SwiftUI
import WebKit

struct GraphVisualizationView: View {

    @State private var selectedLocation = "Bandung"
    @State private var selectedUser: DummyUser?
    @State private var selectedNodeID: String?
    
    @State private var top5Users: [DummyUser] = []
    @State private var top5NodeIDs: [String] = []
    @State private var graphData =
        GraphData(
            nodes: [],
            edges: []
        )

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

            Text("Graph Analytics")
                .font(.largeTitle)
                .fontWeight(.bold)

            Picker(
                "Location",
                selection: $selectedLocation
            ) {

                Text("Bandung")
                    .tag("Bandung")

                Text("Jakarta")
                    .tag("Jakarta")

                Text("Surabaya")
                    .tag("Surabaya")
            }
            .pickerStyle(.segmented)

            GraphWebView(
                graphData: graphData,
                selectedNodeID: selectedNodeID,
                top5NodeIDs: top5NodeIDs
            ) { nodeID in

                selectedNodeID = nodeID

                selectedUser =
                    MatchingEngine.shared
                        .loadUsers()
                        .first {
                            $0.id == nodeID
                        }

                calculateTop5(
                    for: nodeID
                )

                print(
                    "SELECTED:",
                    nodeID
                )
            }
            .frame(height: 550)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 20
                )
            )
            if let user = selectedUser {

                VStack(
                    alignment: .leading,
                    spacing: 10
                ) {

                    Text("Node Information")
                        .font(.headline)

                    Text("Name: \(user.name)")
                    Text("Gender: \(user.gender)")
                    Text("Location: \(user.location)")
                    Text("Personality: \(user.personality)")
                    Text("Cleanliness: \(user.cleanliness)")
                    Text("Noise: \(user.noise_tolerance)")
                    Text("Smoking: \(user.smoking)")
                    Text("Budget: Rp\(user.budget)")
                    Text("Age: \(MatchingEngine.shared.calculateAge(from: user.birthday))")
                    Text("Interests: \(user.interests.joined(separator: ", "))")
                }
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )
                .padding()
                .background(.white)
                .cornerRadius(20)
            }
                
                if !top5Users.isEmpty {

                    VStack(
                        alignment: .leading,
                        spacing: 12
                    ) {

                        Text("Top 5 Recommendations")
                            .font(.headline)

                        ForEach(
                            Array(top5Users.enumerated()),
                            id: \.element.id
                        ) { index, user in

                            VStack(
                                alignment: .leading
                            ) {

                                Text(
                                    "#\(index + 1) \(user.name)"
                                )
                                .fontWeight(.bold)

                                Text(
                                    "\(user.personality)"
                                )
                                .font(.caption)

                                Text(
                                    "Rp\(user.budget)"
                                )
                                .font(.caption)
                            }

                            if index < 4 {

                                Divider()
                            }
                        }
                    }
                    .frame(
                        maxWidth: .infinity,
                        alignment: .leading
                    )
                    .padding()
                    .background(.white)
                    .cornerRadius(20)
                }
                
            Spacer()
        }
        .padding()
    }
    .navigationTitle("Graph")
        .navigationBarTitleDisplayMode(.inline)

        .onAppear {

            loadGraph()
        }

        .onChange(
            of: selectedLocation
        ) { _, _ in

            loadGraph()
        }
    }

    private func loadGraph() {

        graphData =
            MatchingEngine.shared
                .generateLocationGraph(
                    location: selectedLocation
                )
        
        



        print(
            "GRAPH:",
            selectedLocation,
            graphData.nodes.count,
            graphData.edges.count
        )
    }
    
    private func calculateTop5(
        for nodeID: String
    ) {

        guard let selectedUser =
            MatchingEngine.shared
                .loadUsers()
                .first(
                    where: {
                        $0.id == nodeID
                    }
                )
        else {

            return
        }

        let sameLocationUsers =
            MatchingEngine.shared
                .loadUsers()
                .filter {

                    $0.location ==
                    selectedUser.location

                    &&

                    $0.id !=
                    selectedUser.id
                }

        let ranked =
            sameLocationUsers.map {

                user -> (
                    id: String,
                    score: Double,
                    shared: Int,
                    budgetDiff: Int,
                    ageDiff: Int
                )

                in

                let score =
                    MatchingEngine.shared
                        .calculateUserToUserScore(
                            source: selectedUser,
                            target: user
                        )

                let shared =
                    Set(
                        selectedUser.interests
                    )
                    .intersection(
                        Set(
                            user.interests
                        )
                    )
                    .count

                let budgetDiff =
                    abs(
                        selectedUser.budget
                        -
                        user.budget
                    )

                let ageDiff =
                    abs(
                        MatchingEngine.shared
                            .calculateAge(
                                from: selectedUser.birthday
                            )
                        -
                        MatchingEngine.shared
                            .calculateAge(
                                from: user.birthday
                            )
                    )

                return (
                    user.id,
                    score,
                    shared,
                    budgetDiff,
                    ageDiff
                )
            }

        let sorted =
            ranked.sorted {

                if $0.score != $1.score {

                    return
                    $0.score > $1.score
                }

                if $0.shared != $1.shared {

                    return
                    $0.shared > $1.shared
                }

                if $0.budgetDiff != $1.budgetDiff {

                    return
                    $0.budgetDiff < $1.budgetDiff
                }

                return
                $0.ageDiff < $1.ageDiff
            }

        let top5Results =
            Array(
                sorted.prefix(5)
            )

        top5NodeIDs =
            top5Results.map {
                $0.id
            }

        top5Users =
            top5Results.compactMap { result in

                sameLocationUsers.first {
                    $0.id == result.id
                }
            }

        print(
            "TOP 5:",
            top5NodeIDs
        )
    }
}
