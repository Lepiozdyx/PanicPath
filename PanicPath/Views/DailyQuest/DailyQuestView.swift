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
                .padding()
                
                Spacer()
                
                Panel {
                    VStack(spacing: 20) {
                        HStack {
                            Image(systemName: "calendar")
                                .font(.system(size: 24, weight: .heavy))
                                .foregroundStyle(AppColor.gold500)
                            
                            Text(formattedDate(viewModel.currentQuest.date))
                                .font(.system(size: 16, weight: .heavy))
                                .foregroundStyle(AppColor.textSecondary)
                        }
                        
                        Divider()
                            .background(AppColor.gold500)
                        
                        VStack(spacing: 12) {
                            Text(viewModel.currentQuest.questType.description)
                                .font(.system(size: 20, weight: .heavy))
                                .foregroundStyle(AppColor.textPrimary)
                                .multilineTextAlignment(.center)
                            
                            HStack(spacing: 4) {
                                Image(systemName: viewModel.currentQuest.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .font(.system(size: 32, weight: .heavy))
                                    .foregroundStyle(viewModel.currentQuest.isCompleted ? AppColor.green500 : AppColor.textMuted)
                                
                                Text(viewModel.currentQuest.isCompleted ? "COMPLETED" : "ACTIVE")
                                    .font(.system(size: 18, weight: .heavy))
                                    .foregroundStyle(viewModel.currentQuest.isCompleted ? AppColor.green500 : AppColor.yellow500)
                            }
                        }
                        
                        if viewModel.currentQuest.questType == .completeThreeGames {
                            Divider()
                                .background(AppColor.gold500)
                            
                            HStack {
                                Text("Progress:")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(AppColor.textSecondary)
                                
                                Spacer()
                                
                                Text("\(viewModel.currentQuest.gamesCompleted) / 3")
                                    .font(.system(size: 16, weight: .heavy))
                                    .foregroundStyle(AppColor.textPrimary)
                            }
                        }
                    }
                    .padding(.top, AppSpacing.lg)
                }
                .padding()
                .overlay(alignment: .top) {
                    Text("Daily Quest")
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

