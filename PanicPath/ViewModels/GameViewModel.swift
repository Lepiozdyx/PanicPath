import Foundation
import Observation

@Observable
final class GameViewModel {
    var timeBank: Int = 500
    var sortTimer: Int = 90
    var tasks: [GameTask] = []
    var mistakes: Int = 0
    var isGameOver: Bool = false
    var achievements: [Achievement]
    
    @ObservationIgnored var placedTasks: [UUID: Quadrant] = [:]
    @ObservationIgnored var totalPenalties: Int = 0
    @ObservationIgnored var startTime: Date?
    @ObservationIgnored var consecutiveCorrect: Int = 0
    
    private let gameEngine = GameEngine()
    private let storageManager = StorageManager.shared
    @ObservationIgnored private var gameTimerTask: Task<Void, Never>?
    
    init() {
        self.achievements = storageManager.loadAchievements()
    }
    
    var unplacedTasks: [GameTask] {
        tasks.filter { $0.playerQuadrant == nil }
    }
    
    var allTasksPlaced: Bool {
        placedTasks.count == tasks.count
    }
    
    func startGame() {
        timeBank = 500
        sortTimer = 90
        tasks = TaskDataProvider.getAllTasks()
        placedTasks = [:]
        mistakes = 0
        totalPenalties = 0
        isGameOver = false
        startTime = Date()
        consecutiveCorrect = 0
        startTimer()
    }
    
    func resetGame() {
        gameTimerTask?.cancel()
        startGame()
    }
    
    func placeTask(_ task: GameTask, in quadrant: Quadrant) {
        guard let taskIndex = tasks.firstIndex(where: { $0.id == task.id }) else {
            return
        }
        
        tasks[taskIndex].playerQuadrant = quadrant
        placedTasks[task.id] = quadrant
        
        let multiplier = gameEngine.getTimeCostMultiplier(for: quadrant)
        let timeCost = Int(Double(task.duration) * multiplier)
        let penalty = gameEngine.calculatePenalty(task: task, placement: quadrant)
        
        timeBank -= (timeCost + penalty)
        totalPenalties += penalty
        
        if task.correctQuadrant != quadrant {
            mistakes += 1
            consecutiveCorrect = 0
        } else {
            consecutiveCorrect += 1
        }
        
        if allTasksPlaced {
            endGame()
        }
    }
    
    private func startTimer() {
        gameTimerTask?.cancel()
        gameTimerTask = Task { [weak self] in
            while let self, sortTimer > 0, !isGameOver {
                try? await Task.sleep(for: .seconds(1))
                if !Task.isCancelled {
                    sortTimer -= 1
                    if sortTimer == 0 {
                        endGame()
                    }
                }
            }
        }
    }
    
    func endGame() {
        gameTimerTask?.cancel()
        isGameOver = true
        
        let gameState = GameState(
            timeBank: timeBank,
            sortTimer: sortTimer,
            tasks: tasks,
            placedTasks: placedTasks,
            mistakes: mistakes,
            totalPenalties: totalPenalties,
            isGameOver: isGameOver,
            startTime: startTime,
            consecutiveCorrect: consecutiveCorrect
        )
        
        achievements = gameEngine.checkAchievements(gameState: gameState, currentAchievements: achievements)
        storageManager.saveAchievements(achievements)
    }
    
    func getAnalysis() -> [(task: GameTask, isCorrect: Bool)] {
        tasks.map { task in
            (task: task, isCorrect: task.isCorrect)
        }
    }
    
    func getGameState() -> GameState {
        GameState(
            timeBank: timeBank,
            sortTimer: sortTimer,
            tasks: tasks,
            placedTasks: placedTasks,
            mistakes: mistakes,
            totalPenalties: totalPenalties,
            isGameOver: isGameOver,
            startTime: startTime,
            consecutiveCorrect: consecutiveCorrect
        )
    }
}
