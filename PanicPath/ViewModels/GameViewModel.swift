import Foundation
import Observation

@Observable
final class GameViewModel {
    var gameState: GameState
    var achievements: [Achievement]
    
    private let gameEngine = GameEngine()
    private let storageManager = StorageManager.shared
    @ObservationIgnored private var gameTimerTask: Task<Void, Never>?
    
    init() {
        self.gameState = GameState()
        self.achievements = storageManager.loadAchievements()
    }
    
    func startGame() {
        gameState = GameState()
        gameState.tasks = TaskDataProvider.getAllTasks()
        gameState.startTime = Date()
        startTimer()
    }
    
    func resetGame() {
        gameTimerTask?.cancel()
        startGame()
    }
    
    func placeTask(_ task: GameTask, in quadrant: Quadrant) {
        guard let taskIndex = gameState.tasks.firstIndex(where: { $0.id == task.id }) else {
            return
        }
        
        gameState.tasks[taskIndex].playerQuadrant = quadrant
        gameState.placedTasks[task.id] = quadrant
        
        let penalty = gameEngine.calculatePenalty(task: task, placement: quadrant)
        gameState.timeBank -= (task.duration + penalty)
        gameState.totalPenalties += penalty
        
        if task.correctQuadrant != quadrant {
            gameState.mistakes += 1
            gameState.consecutiveCorrect = 0
        } else {
            gameState.consecutiveCorrect += 1
        }
        
        if gameState.allTasksPlaced {
            endGame()
        }
    }
    
    func selectTask(_ task: GameTask) {
        if gameState.selectedTaskId == task.id {
            gameState.selectedTaskId = nil
        } else {
            gameState.selectedTaskId = task.id
        }
    }
    
    func placeSelectedTask(in quadrant: Quadrant) {
        guard let taskId = gameState.selectedTaskId,
              let task = gameState.tasks.first(where: { $0.id == taskId }) else { return }
        placeTask(task, in: quadrant)
        gameState.selectedTaskId = nil
    }
    
    private func startTimer() {
        gameTimerTask?.cancel()
        gameTimerTask = Task {
            while gameState.sortTimer > 0 && !gameState.isGameOver {
                try? await Task.sleep(for: .seconds(1))
                if !Task.isCancelled {
                    gameState.sortTimer -= 1
                    if gameState.sortTimer == 0 {
                        endGame()
                    }
                }
            }
        }
    }
    
    func endGame() {
        gameTimerTask?.cancel()
        gameState.isGameOver = true
        
        achievements = gameEngine.checkAchievements(gameState: gameState, currentAchievements: achievements)
        storageManager.saveAchievements(achievements)
    }
    
    func getAnalysis() -> [(task: GameTask, isCorrect: Bool)] {
        gameState.tasks.map { task in
            (task: task, isCorrect: task.isCorrect)
        }
    }
}
