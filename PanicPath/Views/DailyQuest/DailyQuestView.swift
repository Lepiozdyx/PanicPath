import SwiftUI

struct DailyQuestView: View {
    @State private var viewModel = DailyQuestViewModel()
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
                    Text("DAILY QUEST")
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
                
                Spacer()
                
                Panel {
                    VStack(spacing: 20) {
                        HStack {
                            Image(systemName: "calendar")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundStyle(AppColor.gold500)
                            
                            Text(formattedDate(viewModel.currentQuest.date))
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundStyle(AppColor.textSecondary)
                        }
                        
                        Divider()
                            .background(AppColor.gold500)
                        
                        VStack(spacing: 12) {
                            Text(viewModel.currentQuest.questType.description)
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundStyle(AppColor.textPrimary)
                                .multilineTextAlignment(.center)
                            
                            HStack(spacing: 12) {
                                Image(systemName: viewModel.currentQuest.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundStyle(viewModel.currentQuest.isCompleted ? AppColor.green500 : AppColor.textMuted)
                                
                                Text(viewModel.currentQuest.isCompleted ? "COMPLETED" : "ACTIVE")
                                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                                    .foregroundStyle(viewModel.currentQuest.isCompleted ? AppColor.green500 : AppColor.yellow500)
                            }
                        }
                        
                        if viewModel.currentQuest.questType == .completeThreeGames {
                            Divider()
                                .background(AppColor.gold500)
                            
                            HStack {
                                Text("Progress:")
                                    .font(.system(size: 14, weight: .semibold, design: .rounded))
                                    .foregroundStyle(AppColor.textSecondary)
                                
                                Spacer()
                                
                                Text("\(viewModel.currentQuest.gamesCompleted) / 3")
                                    .font(.system(size: 16, weight: .heavy, design: .rounded))
                                    .foregroundStyle(AppColor.textPrimary)
                            }
                        }
                    }
                }
                .padding(.horizontal, 24)
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            viewModel.refresh()
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
}

#Preview {
    NavigationStack {
        DailyQuestView()
    }
}

