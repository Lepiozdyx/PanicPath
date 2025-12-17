import SwiftUI

struct PlayView: View {
    @State private var gameViewModel = GameViewModel()
    @State private var dailyQuestViewModel = DailyQuestViewModel()
    @State private var showGameOver = false
    @State private var showAnalysis = false
    @State private var dragState = DragState()
    @State private var quadrantFrames: [Quadrant: CGRect] = [:]
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            BackgroundView()
            
            VStack(spacing: 20) {
                HStack(alignment: .top) {
                    IconButton(systemName: "arrow.left", action:  {
                        dismiss()
                    }, accessibilityLabel: "Back to menu")
                    
                    IconButton(systemName: "arrow.counterclockwise", action:  {
                        gameViewModel.resetGame()
                        showGameOver = false
                        showAnalysis = false
                    }, accessibilityLabel: "Reset game")
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 12) {
                        TimeChip(label: "Time Remaining:", value: "\(gameViewModel.gameState.timeBank)m")
                        TimeChip(label: "Timer:", value: "\(gameViewModel.gameState.sortTimer)s")
                    }
                }
                .padding()
                
                
                MatrixGridView(
                    gameViewModel: gameViewModel,
                    quadrantFrames: $quadrantFrames,
                    dragPosition: dragState.isDragging ? dragState.position : nil
                )
                
                Spacer()
            }
            .safeAreaInset(edge: .bottom) {
                TaskCarouselView(
                    gameViewModel: gameViewModel,
                    dragState: $dragState,
                    quadrantFrames: quadrantFrames
                )
            }
            
            if let task = dragState.task, dragState.isDragging {
                TaskCardContent(task: task)
                    .position(dragState.position)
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

#Preview {
    PlayView()
}
