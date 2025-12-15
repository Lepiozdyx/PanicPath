import SwiftUI

struct AchievementsView: View {
    @State private var viewModel = AchievementsViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            BackgroundView()
            
            VStack(spacing: 0) {
                HStack {
                    IconButton(systemName: "arrow.left", action:  {
                        dismiss()
                    }, accessibilityLabel: "Back to menu")
                    
                    Spacer()
                }
                .padding(.horizontal, 18)
                .padding(.top, 18)
                
                ZStack {
                    Text("ACHIEVEMENTS")
                        .panelTitleStyle()
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(AppColor.backgroundSurface)
                        .cornerRadius(AppRadius.pill)
                        .overlay(
                            RoundedRectangle(cornerRadius: AppRadius.pill)
                                .stroke(AppColor.gold500, lineWidth: 2)
                        )
                        .elevation1()
                }
                .padding(.top, 20)
                
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(viewModel.achievements) { achievement in
                            AchievementCardView(achievement: achievement)
                        }
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 32)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            viewModel.refresh()
        }
    }
}

struct AchievementCardView: View {
    let achievement: Achievement
    
    var body: some View {
        HStack(spacing: 14) {
            Image(achievement.iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 52, height: 52)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(achievement.title)
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundStyle(AppColor.textPrimary)
                
                Text(achievement.description)
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(AppColor.textSecondary)
                    .lineLimit(2)
            }
            
            Spacer()
            
            if achievement.isUnlocked {
                ZStack {
                    Circle()
                        .fill(AppColor.green500)
                        .frame(width: 52, height: 52)
                    
                    Image(systemName: "checkmark")
                        .font(.system(size: 22, weight: .heavy))
                        .foregroundStyle(AppColor.backgroundBase)
                }
            } else {
                Circle()
                    .stroke(AppColor.textMuted.opacity(0.3), lineWidth: 2)
                    .frame(width: 52, height: 52)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .frame(height: 74)
        .background(AppColor.backgroundSurface)
        .cornerRadius(AppRadius.lg)
        .overlay(
            RoundedRectangle(cornerRadius: AppRadius.lg)
                .stroke(AppColor.gold500, lineWidth: 2)
        )
        .elevation1()
    }
}

#Preview {
    NavigationStack {
        AchievementsView()
    }
}

