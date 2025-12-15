import SwiftUI

struct BackgroundView: View {
    var body: some View {
        LinearGradient(
            colors: [Color(hex: "#1E2337"), Color(hex: "#2A2F4F")],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

