import SwiftUI

struct SecondaryButton: View {
    let title: String
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .menuButtonTitleStyle()
                .frame(maxWidth: .infinity)
                .frame(height: 82)
                .background(AppColor.yellow500)
                .cornerRadius(AppRadius.menuButton)
        }
        .buttonStyle(PlainButtonStyle())
        .elevation1()
        .scaleEffect(isPressed ? 0.98 : 1.0)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
    }
}

