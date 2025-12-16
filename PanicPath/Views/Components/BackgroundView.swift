import SwiftUI

struct BackgroundView: View {
    var body: some View {
        Image(.bg)
            .resizable()
            .ignoresSafeArea()
    }
}

#Preview {
    BackgroundView()
}
