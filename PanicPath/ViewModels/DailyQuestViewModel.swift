import Foundation
import Observation

@Observable
final class DailyQuestViewModel {
    var currentQuest: DailyQuest
    
    private let storageManager = StorageManager.shared
    private let gameEngine = GameEngine()
    
    init() {
        if let savedQuest = storageManager.loadDailyQuest(),
           savedQuest.isSameDay(as: Date()) {
            self.currentQuest = savedQuest
        } else {
            self.currentQuest = DailyQuestViewModel.generateNewQuest()
            storageManager.saveDailyQuest(currentQuest)
        }
    }
    
    func onGamePlayed(completed: Bool) {
        currentQuest = gameEngine.updateDailyQuest(currentQuest, gameCompleted: completed)
        storageManager.saveDailyQuest(currentQuest)
    }
    
    func refresh() {
        if let savedQuest = storageManager.loadDailyQuest(),
           savedQuest.isSameDay(as: Date()) {
            currentQuest = savedQuest
        } else {
            currentQuest = DailyQuestViewModel.generateNewQuest()
            storageManager.saveDailyQuest(currentQuest)
        }
    }
    
    private static func generateNewQuest() -> DailyQuest {
        let questTypes: [QuestType] = [.completeLevel, .playGame, .completeThreeGames]
        let randomType = questTypes.randomElement() ?? .playGame
        return DailyQuest(questType: randomType, date: Date())
    }
}

