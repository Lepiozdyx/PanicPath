import Foundation

struct GameState: Codable, Equatable {
    var timeBank: Int
    var sortTimer: Int
    var tasks: [GameTask]
    var placedTasks: [UUID: Quadrant]
    var mistakes: Int
    var totalPenalties: Int
    var isGameOver: Bool
    var startTime: Date?
    var consecutiveCorrect: Int
    
    init(
        timeBank: Int = 500,
        sortTimer: Int = 90,
        tasks: [GameTask] = [],
        placedTasks: [UUID: Quadrant] = [:],
        mistakes: Int = 0,
        totalPenalties: Int = 0,
        isGameOver: Bool = false,
        startTime: Date? = nil,
        consecutiveCorrect: Int = 0
    ) {
        self.timeBank = timeBank
        self.sortTimer = sortTimer
        self.tasks = tasks
        self.placedTasks = placedTasks
        self.mistakes = mistakes
        self.totalPenalties = totalPenalties
        self.isGameOver = isGameOver
        self.startTime = startTime
        self.consecutiveCorrect = consecutiveCorrect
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

