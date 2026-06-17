//
//  MatchingLoadingView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct MatchingLoadingView: View {
    
    @EnvironmentObject var userData: UserData
    @EnvironmentObject var matchStore: MatchStore

    @State private var animate = false
    @State private var goToSwipe = false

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

            VStack(spacing: 30) {

                Spacer()

                Image(systemName: "house.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                    .scaleEffect(
                        animate ? 1.15 : 0.9
                    )
                    .animation(
                        .easeInOut(duration: 1)
                        .repeatForever(),
                        value: animate
                    )

                Text("Finding Your Nestie 🏡")
                    .font(.title)
                    .fontWeight(.bold)

                Text("""
Matching you with the most compatible roommates...
""")
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)

                ProgressView()
                    .tint(
                        Color(hex: "#6B54A0")
                    )
                    .scaleEffect(1.4)

                Spacer()
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)

        .navigationDestination(isPresented: $goToSwipe) {

            SwipeMatchView()
        }

        .onAppear {

            animate = true

            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                
                print("LOADING STARTED")

                matchStore.matches =
                    MatchingEngine.shared.findMatches(
                        for: userData
                    )

                print("MATCHES FOUND")
                print(matchStore.matches.count)

                matchStore.matches =
                    MatchingEngine.shared.findMatches(
                        for: userData
                    )
                
                let graph =
                    MatchingEngine.shared.generateGraph(
                        for: userData
                    )

                print("NODES:", graph.nodes.count)
                print("EDGES:", graph.edges.count)

                print("TOTAL MATCHES:")
                print(matchStore.matches.count)

                for match in matchStore.matches {

                    print(
                        match.user.name,
                        match.score
                    )
                }

                goToSwipe = true
            }
        }
    }
}

#Preview {

    NavigationStack {

        MatchingLoadingView()
            .environmentObject(UserData())
            .environmentObject(MatchStore())
    }
}
