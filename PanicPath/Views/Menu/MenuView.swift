import SwiftUI

struct MenuView: View {
    var body: some View {
        ZStack {
            BackgroundView()
            
            VStack(spacing: AppSpacing.buttonStackSpacing) {
                Spacer()
                
                RoundedRectangle(cornerRadius: AppRadius.xl)
                    .fill(AppColor.green500)
                    .frame(width: 170, height: 170)
                    .elevation1()
                
                Spacer()
                
                VStack(spacing: AppSpacing.buttonStackSpacing) {
                    NavigationLink(value: NavigationDestination.play) {
                        Text("PLAY")
                            .menuButtonTitleStyle()
                            .frame(maxWidth: .infinity)
                            .frame(height: 86)
                            .background(AppColor.green500)
                            .cornerRadius(AppRadius.menuButton)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .elevation2()
                    
                    NavigationLink(value: NavigationDestination.achievements) {
                        Text("ACHIEVEMENTS")
                            .menuButtonTitleStyle()
                            .frame(maxWidth: .infinity)
                            .frame(height: 82)
                            .background(AppColor.yellow500)
                            .cornerRadius(AppRadius.menuButton)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .elevation1()
                    
                    NavigationLink(value: NavigationDestination.dailyQuest) {
                        Text("DAILY QUEST")
                            .menuButtonTitleStyle()
                            .frame(maxWidth: .infinity)
                            .frame(height: 82)
                            .background(AppColor.yellow500)
                            .cornerRadius(AppRadius.menuButton)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .elevation1()
                    
                    NavigationLink(value: NavigationDestination.settings) {
                        Text("SETTINGS")
                            .menuButtonTitleStyle()
                            .frame(maxWidth: .infinity)
                            .frame(height: 82)
                            .background(AppColor.yellow500)
                            .cornerRadius(AppRadius.menuButton)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .elevation1()
                    
                    NavigationLink(value: NavigationDestination.theory) {
                        Text("THEORY")
                            .menuButtonTitleStyle()
                            .frame(maxWidth: .infinity)
                            .frame(height: 82)
                            .background(AppColor.yellow500)
                            .cornerRadius(AppRadius.menuButton)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .elevation1()
                }
                .padding(.horizontal, AppSpacing.screenPaddingHorizontal)
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationDestination(for: NavigationDestination.self) { destination in
            switch destination {
            case .menu:
                MenuView()
            case .play:
                PlayView()
            case .achievements:
                AchievementsView()
            case .dailyQuest:
                DailyQuestView()
            case .settings:
                SettingsView()
            case .theory:
                TheoryView()
            }
        }
    }
}

#Preview {
    NavigationStack {
        MenuView()
    }
}

