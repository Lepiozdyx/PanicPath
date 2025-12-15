import SwiftUI

struct GameOverView: View {
    let gameState: GameState
    let onMenu: () -> Void
    let onRetry: () -> Void
    let onAnalysis: () -> Void
    
    var body: some View {
        ZStack {
            AppColor.overlayDim
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                ZStack {
                    Text("GAME OVER")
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
                
                VStack(spacing: 22) {
                    VStack(spacing: 16) {
                        StatRow(label: "ACCURACY", value: String(format: "%.0f%%", gameState.accuracy))
                        StatRow(label: "MISTAKES", value: "\(gameState.mistakes)")
                        StatRow(label: "TIME LEFT", value: "\(gameState.timeBank)m")
                    }
                    .padding(.top, 12)
                    
                    Divider()
                        .background(AppColor.gold500)
                        .padding(.horizontal, 16)
                    
                    VStack(spacing: 12) {
                        CTAButton(title: "MENU", action: onMenu)
                        CTAButton(title: "RETRY", action: onRetry)
                        CTAButton(title: "ANALYSIS", action: onAnalysis)
                    }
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

struct StatRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(AppColor.textSecondary)
            
            Spacer()
            
            Text(value)
                .font(.system(size: 20, weight: .heavy, design: .rounded))
                .foregroundStyle(AppColor.textPrimary)
        }
        .padding(.horizontal, 16)
    }
}

