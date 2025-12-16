import SwiftUI

struct TimeChip: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack(spacing: 8) {
            Text(label)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(AppColor.textSecondary)
            Text(value)
                .font(.system(size: 18, weight: .heavy, design: .rounded))
                .foregroundStyle(AppColor.textPrimary)
        }
        .padding(.horizontal, 16)
        .frame(height: 44)
        .background(AppColor.backgroundSurface)
        .cornerRadius(AppRadius.pill)
        .overlay(
            RoundedRectangle(cornerRadius: AppRadius.pill)
                .stroke(AppColor.gold500, lineWidth: 2)
        )
        .elevation1()
    }
}

#Preview {
    TimeChip(label: "Time", value: "123")
}
