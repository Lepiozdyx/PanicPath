import SwiftUI

struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .menuButtonTitleStyle()
                .frame(maxWidth: .infinity)
                .frame(height: 86)
                .background(AppColor.green500)
                .cornerRadius(AppRadius.menuButton)
        }
        .buttonStyle(PlainButtonStyle())
        .elevation2()
        .scaleEffect(isPressed ? 0.98 : 1.0)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
    }
}

