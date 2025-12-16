import SwiftUI

struct CTAButton: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 20, weight: .heavy, design: .rounded))
                .foregroundStyle(AppColor.textPrimary)
                .outlinedText(color: AppColor.backgroundBase, width: 2)
                .textShadow()
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(AppColor.green500)
                .cornerRadius(AppRadius.pill)
                .overlay(
                    RoundedRectangle(cornerRadius: AppRadius.pill)
                        .stroke(AppColor.gold500, lineWidth: 2)
                )
        }
        .buttonStyle(.plain)
        .elevation1()
    }
}

#Preview {
    CTAButton(title: "Play", action: {})
        .padding()
}
