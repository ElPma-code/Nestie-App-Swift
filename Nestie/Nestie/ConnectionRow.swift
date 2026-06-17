//
//  ConnectionRow.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct ConnectionRow: View {

    let users: String
    let score: String

    var body: some View {

        HStack {

            Text(users)

            Spacer()

            Text(score)
                .fontWeight(.bold)
                .foregroundColor(
                    Color(hex: "#A8C5A0")
                )
        }
        .padding()
        .background(
            Color(hex: "#FDF8F3")
        )
        .cornerRadius(15)
    }
}
