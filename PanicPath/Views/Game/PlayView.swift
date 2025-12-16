import SwiftUI

struct PlayView: View {
    @State private var gameViewModel = GameViewModel()
    @State private var dailyQuestViewModel = DailyQuestViewModel()
    @State private var showGameOver = false
    @State private var showAnalysis = false
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            BackgroundView()
            
            VStack(spacing: 20) {
                HStack {
                    IconButton(systemName: "arrow.left", action:  {
                        dismiss()
                    }, accessibilityLabel: "Back to menu")
                    
                    Spacer()
                    
                    IconButton(systemName: "arrow.counterclockwise", action:  {
                        gameViewModel.resetGame()
                        showGameOver = false
                        showAnalysis = false
                    }, accessibilityLabel: "Reset game")
                }
                .padding(.horizontal, 18)
                .padding(.top, 18)
                
                HStack(spacing: 12) {
                    TimeChip(label: "Time:", value: "\(gameViewModel.gameState.timeBank)m")
                    TimeChip(label: "Timer:", value: "\(gameViewModel.gameState.sortTimer)s")
                }
                
                MatrixGridView(gameViewModel: gameViewModel)
                
                Spacer()
            }
            .safeAreaInset(edge: .bottom) {
                TaskCarouselView(gameViewModel: gameViewModel)
                    .background(AppColor.backgroundBase.opacity(0.9))
            }
            
            if showGameOver {
                GameOverView(
                    gameState: gameViewModel.gameState,
                    onMenu: {
                        dismiss()
                    },
                    onRetry: {
                        gameViewModel.resetGame()
                        showGameOver = false
                        showAnalysis = false
                    },
                    onAnalysis: {
                        showAnalysis = true
                    }
                )
            }
            
            if showAnalysis {
                AnalysisView(
                    analysis: gameViewModel.getAnalysis(),
                    onClose: {
                        showAnalysis = false
                    }
                )
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            if gameViewModel.gameState.tasks.isEmpty {
                gameViewModel.startGame()
            }
        }
        .onChange(of: gameViewModel.gameState.isGameOver) { _, newValue in
            if newValue {
                showGameOver = true
                let isSuccess = gameViewModel.gameState.mistakes == 0
                dailyQuestViewModel.onGamePlayed(completed: isSuccess)
            }
        }
    }
}

#Preview {
    PlayView()
}
