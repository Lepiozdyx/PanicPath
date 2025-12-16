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
                .padding()
                
                Spacer()
                
                Panel {
                    VStack(spacing: 16) {
                        ForEach(viewModel.achievements) { achievement in
                            AchievementCardView(achievement: achievement)
                        }
                    }
                    .padding(.top, AppSpacing.lg)
                }
                .padding()
                .overlay(alignment: .top) {
                    Text("Achievements")
                        .panelTitleStyle()
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(AppColor.backgroundSurface)
                        .cornerRadius(AppRadius.pill)
                        .overlay(
                            RoundedRectangle(cornerRadius: AppRadius.pill)
                                .stroke(AppColor.gold500, lineWidth: 2)
                        )
                        .elevation()
                        .offset(y: -12)
                }
                
                Spacer()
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
        HStack(spacing: 8) {
            Image(achievement.iconName)
                .resizable()
                .scaledToFit()
                .frame(height: 52)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(achievement.title)
                    .font(.system(size: 14, weight: .heavy))
                    .foregroundStyle(AppColor.textPrimary)
                
                Text(achievement.description)
                    .font(.system(size: 10, weight: .bold))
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
                        .font(.system(size: 32, weight: .heavy))
                        .foregroundStyle(AppColor.backgroundBase)
                }
            } else {
                Circle()
                    .stroke(AppColor.textMuted.opacity(0.3), lineWidth: 2)
                    .frame(width: 52, height: 52)
            }
        }
        .padding()
        .frame(height: 80)
        .background(AppColor.backgroundSurface)
        .cornerRadius(AppRadius.sm)
        .overlay(
            RoundedRectangle(cornerRadius: AppRadius.sm)
                .stroke(AppColor.gold500, lineWidth: 2)
        )
    }
}

#Preview {
    NavigationStack {
        AchievementsView()
    }
}

