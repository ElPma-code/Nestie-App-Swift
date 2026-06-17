//
//  ChatListView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct ChatUser: Identifiable {

    let id = UUID()

    let name: String

    let lastMessage: String
}

struct ChatListView: View {

    let chats = [

        ChatUser(
            name: "Sarah",
            lastMessage: "Hi! Nice to meet you!"
        ),

        ChatUser(
            name: "Maya",
            lastMessage: "Which area are you looking for?"
        )
    ]

    var body: some View {

        List(chats) { chat in

            NavigationLink {

                ChatDetailView(
                    userName: chat.name
                )

            } label: {

                VStack(alignment: .leading) {

                    Text(chat.name)
                        .fontWeight(.bold)

                    Text(chat.lastMessage)
                        .foregroundColor(.gray)
                }
            }
        }
        .navigationTitle("Chats")
    }
}
