import SwiftUI

struct AnalysisView: View {
    let analysis: [(task: GameTask, isCorrect: Bool)]
    let onClose: () -> Void
    
    var body: some View {
        ZStack {
            AppColor.overlayDim
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                ZStack {
                    Text("ANALYSIS")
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
                        .offset(y: -28)
                }
                
                VStack(spacing: 0) {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(analysis, id: \.task.id) { item in
                                AnalysisRowView(task: item.task, isCorrect: item.isCorrect)
                            }
                        }
                        .padding(.vertical, 12)
                    }
                    .frame(maxHeight: 400)
                    
                    Divider()
                        .background(AppColor.gold500)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    
                    CTAButton(title: "CLOSE", action: onClose)
                        .padding(.bottom, 12)
                }
                .padding(18)
                .background(AppColor.backgroundSurface)
                .cornerRadius(AppRadius.panel)
                .overlay(
                    RoundedRectangle(cornerRadius: AppRadius.panel)
                        .stroke(AppColor.gold500, lineWidth: 2)
                )
                .elevation2()
                .padding(.horizontal, 24)
            }
        }
    }
}

struct AnalysisRowView: View {
    let task: GameTask
    let isCorrect: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(task.title)
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(AppColor.textPrimary)
                
                Spacer()
                
                Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(isCorrect ? AppColor.green500 : AppColor.red500)
            }
            
            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your choice:")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppColor.textMuted)
                    
                    if let playerChoice = task.playerQuadrant {
                        Text(playerChoice.title)
                            .font(.system(size: 14, weight: .heavy, design: .rounded))
                            .foregroundStyle(AppColor.textPrimary)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(playerChoice.color.opacity(0.7))
                            .cornerRadius(8)
                    } else {
                        Text("Not placed")
                            .font(.system(size: 14, weight: .heavy, design: .rounded))
                            .foregroundStyle(AppColor.textMuted)
                    }
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Correct:")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppColor.textMuted)
                    
                    Text(task.correctQuadrant.title)
                        .font(.system(size: 14, weight: .heavy, design: .rounded))
                        .foregroundStyle(AppColor.textPrimary)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(task.correctQuadrant.color)
                        .cornerRadius(8)
                }
            }
        }
        .padding(12)
        .background(AppColor.backgroundBase)
        .cornerRadius(AppRadius.sm)
    }
}

