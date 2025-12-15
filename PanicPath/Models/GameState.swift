import Foundation

struct GameState: Codable {
    var timeBank: Int
    var sortTimer: Int
    var tasks: [GameTask]
    var placedTasks: [UUID: Quadrant]
    var mistakes: Int
    var totalPenalties: Int
    var isGameOver: Bool
    var startTime: Date?
    var consecutiveCorrect: Int
    var selectedTaskId: UUID?
    
    init() {
        self.timeBank = 500
        self.sortTimer = 90
        self.tasks = []
        self.placedTasks = [:]
        self.mistakes = 0
        self.totalPenalties = 0
        self.isGameOver = false
        self.startTime = nil
        self.consecutiveCorrect = 0
        self.selectedTaskId = nil
    }
    
    var accuracy: Double {
        guard !tasks.isEmpty else { return 0 }
        let correct = tasks.filter { $0.isCorrect }.count
        return Double(correct) / Double(tasks.count) * 100
    }
    
    var efficiencyScore: Int {
        (tasks.count - mistakes) * 10
    }
    
    var allTasksPlaced: Bool {
        placedTasks.count == tasks.count
    }
}

