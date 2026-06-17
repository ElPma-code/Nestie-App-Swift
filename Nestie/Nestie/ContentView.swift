import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let a, r, g, b: UInt64

        switch hex.count {
        case 3:
            (a, r, g, b) = (
                255,
                (int >> 8) * 17,
                (int >> 4 & 0xF) * 17,
                (int & 0xF) * 17
            )

        case 6:
            (a, r, g, b) = (
                255,
                int >> 16,
                int >> 8 & 0xFF,
                int & 0xFF
            )

        case 8:
            (a, r, g, b) = (
                int >> 24,
                int >> 16 & 0xFF,
                int >> 8 & 0xFF,
                int & 0xFF
            )

        default:
            (a, r, g, b) = (1, 1, 1, 1)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct ContentView: View {

    var body: some View {

        NavigationStack {

            ZStack {

                LinearGradient(
                    colors: [
                        Color(hex: "#FFFFFF"),
                        Color(hex: "#FDF8F3")
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 25) {

                    Spacer()

                    Image("Nestie_Logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180, height: 180)

                    Text("Nestie")
                        .font(.largeTitle)
                        .fontWeight(.bold)

                    Text("Find your perfect roommate")
                        .foregroundColor(.gray)

                    NavigationLink {

                        RoleSelectionView()

                    } label: {

                        Text("Find My Nestie")
                            .fontWeight(.bold)
                            .frame(width: 250, height: 55)
                            .background(
                                Color(hex: "#E8A4B8")
                            )
                            .foregroundColor(.black)
                            .cornerRadius(16)
                    }

                    Spacer()

                    VStack(spacing: 4) {

                        Text("By")
                            .foregroundColor(.gray)

                        Text("Aira & Elyne")
                            .fontWeight(.bold)
                    }
                    .padding(.bottom, 20)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
