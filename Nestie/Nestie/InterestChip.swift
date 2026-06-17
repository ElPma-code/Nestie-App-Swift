//
//  InterestChip.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct InterestChip: View {

    let title: String

    let isSelected: Bool

    var body: some View {

        Text(title)
            .fontWeight(.medium)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .padding(.horizontal, 10)
            .background(

                isSelected
                ? Color(hex: "#A8C5A0")
                : Color.white
            )
            .foregroundColor(.black)
            .cornerRadius(15)
            .overlay {

                RoundedRectangle(cornerRadius: 15)
                    .stroke(

                        isSelected
                        ? Color(hex: "#A8C5A0")
                        : Color.gray.opacity(0.2),

                        lineWidth: 1
                    )
            }
            .shadow(
                color: .black.opacity(0.03),
                radius: 3
            )
    }
}
