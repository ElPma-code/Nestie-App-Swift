//
//  PreferenceSection.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct PreferenceSection: View {

    let title: String

    @Binding var selection: String

    let options: [String]

    var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text(title)
                .fontWeight(.semibold)

            ForEach(options, id: \.self) { option in

                Button {

                    selection = option

                } label: {

                    HStack {

                        Text(option)

                        Spacer()

                        if selection == option {

                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(
                                    Color(hex: "#A8C5A0")
                                )
                        }
                    }
                    .padding()
                    .background(

                        selection == option
                        ? Color(hex: "#A8C5A0").opacity(0.25)
                        : Color.white
                    )
                    .cornerRadius(15)
                    .overlay {

                        RoundedRectangle(cornerRadius: 15)
                            .stroke(

                                selection == option
                                ? Color(hex: "#A8C5A0")
                                : Color.gray.opacity(0.15),

                                lineWidth: 1
                            )
                    }
                }
                .foregroundColor(.black)
            }
        }
    }
}
