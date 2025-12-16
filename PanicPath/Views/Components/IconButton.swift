import SwiftUI

struct IconButton: View {
    let systemName: String
    let action: () -> Void
    var accessibilityLabel: String?
    
    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(AppColor.textPrimary)
                .frame(width: 56, height: 56)
                .background(AppColor.green500)
                .cornerRadius(AppRadius.iconButton)
                .overlay(
                    RoundedRectangle(cornerRadius: AppRadius.iconButton)
                        .stroke(AppColor.gold500, lineWidth: 2)
                )
        }
        .buttonStyle(.plain)
        .elevation1()
        .accessibilityLabel(accessibilityLabel ?? "")
    }
}

#Preview {
    IconButton(systemName: "Button", action: {}, accessibilityLabel: "")
}
