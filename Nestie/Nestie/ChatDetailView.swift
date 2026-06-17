//
//  ChatDetailView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct ChatDetailView: View {

    let userName: String

    @State private var message = ""

    var body: some View {

        VStack {

            ScrollView {

                VStack(spacing: 15) {

                    Text("Hi 👋")
                        .padding()
                        .background(
                            Color(hex: "#F5C8A0")
                        )
                        .cornerRadius(15)

                    Text("Nice to meet you!")
                        .padding()
                        .background(
                            Color(hex: "#C4B5E8")
                        )
                        .cornerRadius(15)
                }
                .padding()
            }

            HStack {

                TextField(
                    "Type a message...",
                    text: $message
                )
                .textFieldStyle(.roundedBorder)

                Button("Send") {

                }
            }
            .padding()
        }
        .navigationTitle(userName)
    }
}
