import SwiftUI

struct MenuView: View {
    var body: some View {
        ZStack {
            BackgroundView()
            
            VStack(spacing: AppSpacing.buttonStackSpacing) {
                Spacer()
                
                RoundedRectangle(cornerRadius: AppRadius.xl)
                    .fill(AppColor.green500)
                    .frame(width: 150, height: 150)
                    .elevation1()
                
                Spacer()
                
                VStack(spacing: AppSpacing.buttonStackSpacing) {
                    NavigationLink(value: NavigationDestination.play) {
                        Text("Play")
                            .menuButtonTitleStyle()
                            .frame(maxWidth: .infinity)
                            .frame(height: 90)
                            .background(AppColor.green500)
                            .cornerRadius(AppRadius.menuButton)
                    }
                    .buttonStyle(.plain)
                    .elevation2()
                    
                    VStack(spacing: AppSpacing.buttonStackSpacing) {
                        NavigationLink(value: NavigationDestination.achievements) {
                            Text("Achievements")
                                .menuButtonTitleStyle()
                                .frame(maxWidth: .infinity)
                                .frame(height: 80)
                                .background(AppColor.yellow500)
                                .cornerRadius(AppRadius.menuButton)
                        }
                        .buttonStyle(.plain)
                        .elevation1()
                        
                        NavigationLink(value: NavigationDestination.dailyQuest) {
                            Text("Daily Quest")
                                .menuButtonTitleStyle()
                                .frame(maxWidth: .infinity)
                                .frame(height: 80)
                                .background(AppColor.yellow500)
                                .cornerRadius(AppRadius.menuButton)
                        }
                        .buttonStyle(.plain)
                        .elevation1()
                        
                        NavigationLink(value: NavigationDestination.settings) {
                            Text("Settings")
                                .menuButtonTitleStyle()
                                .frame(maxWidth: .infinity)
                                .frame(height: 80)
                                .background(AppColor.yellow500)
                                .cornerRadius(AppRadius.menuButton)
                        }
                        .buttonStyle(.plain)
                        .elevation1()
                        
                        NavigationLink(value: NavigationDestination.theory) {
                            Text("Theory")
                                .menuButtonTitleStyle()
                                .frame(maxWidth: .infinity)
                                .frame(height: 80)
                                .background(AppColor.yellow500)
                                .cornerRadius(AppRadius.menuButton)
                        }
                        .buttonStyle(.plain)
                        .elevation1()
                    }
                    .padding(.horizontal, AppSpacing.screenPaddingHorizontal)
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

