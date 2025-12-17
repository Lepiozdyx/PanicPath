import SwiftUI

struct PlayView: View {
    @State private var gameViewModel = GameViewModel()
    @State private var dailyQuestViewModel = DailyQuestViewModel()
    @State private var showGameOver = false
    @State private var showAnalysis = false
    @State private var dragStateManager = DragStateManager()
    @State private var quadrantFrames: [Quadrant: CGRect] = [:]
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            BackgroundView()
            
            VStack(spacing: 20) {
                HeaderView(
                    timeBank: gameViewModel.gameState.timeBank,
                    sortTimer: gameViewModel.gameState.sortTimer,
                    onBack: { dismiss() },
                    onReset: {
                        gameViewModel.resetGame()
                        showGameOver = false
                        showAnalysis = false
                    }
                )
                
                MatrixGridView(
                    quadrantFrames: $quadrantFrames,
                    targetQuadrant: dragStateManager.targetQuadrant
                )
                
                Spacer()
            }
            .safeAreaInset(edge: .bottom) {
                TaskCarouselView(
                    unplacedTasks: gameViewModel.gameState.tasks.filter { $0.playerQuadrant == nil },
                    dragStateManager: dragStateManager,
                    quadrantFrames: quadrantFrames,
                    onDrop: { task, quadrant in
                        gameViewModel.placeTask(task, in: quadrant)
                    }
                )
            }
            
            if let task = dragStateManager.task, dragStateManager.isDragging {
                TaskCardContent(task: task)
                    .position(dragStateManager.position)
                    .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                    .allowsHitTesting(false)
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

private struct HeaderView: View {
    let timeBank: Int
    let sortTimer: Int
    let onBack: () -> Void
    let onReset: () -> Void
    
    var body: some View {
        HStack(alignment: .top) {
            IconButton(systemName: "arrow.left", action: onBack, accessibilityLabel: "Back to menu")
            IconButton(systemName: "arrow.counterclockwise", action: onReset, accessibilityLabel: "Reset game")
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 12) {
                TimeChip(label: "Time Remaining:", value: "\(timeBank)m")
                TimeChip(label: "Timer:", value: "\(sortTimer)s")
            }
        }
        .padding()
    }
}

#Preview {
    PlayView()
}
