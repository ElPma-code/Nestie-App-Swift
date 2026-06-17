//
//  RoleSelectionView.swift
//  Nestie
//
//  Created by Elyne Puryatma on 14/06/26.
//

import SwiftUI

struct RoleSelectionView: View {

    var body: some View {

        ZStack {

            Color(hex: "#FDF8F3")
                .ignoresSafeArea()

            VStack(spacing: 40) {

                Spacer()

                Text("Who Are You?")
                    .font(.system(size: 32,
                                  weight: .bold,
                                  design: .rounded))

                Text("Choose your role to continue")
                    .foregroundColor(.gray)

                VStack(spacing: 20) {

                    NavigationLink {

                        AdminDashboardView()

                    } label: {

                        Text("ADMIN")
                            .fontWeight(.bold)
                            .frame(width: 250,
                                   height: 55)
                            .background(Color(hex: "#C4B5E8"))
                            .foregroundColor(.black)
                            .cornerRadius(15)
                    }

                    NavigationLink {

                        UserIdentityPage()

                    } label: {

                        Text("USER")
                            .fontWeight(.bold)
                            .frame(width: 250,
                                   height: 55)
                            .background(Color(hex: "#E8A4B8"))
                            .foregroundColor(.black)
                            .cornerRadius(15)
                    }

                }

                Spacer()
            }
        }
    }
}

#Preview {
    RoleSelectionView()
}
