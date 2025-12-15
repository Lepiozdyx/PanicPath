import Foundation

enum QuestType: String, Codable {
    case completeLevel
    case playGame
    case completeThreeGames
    
    var description: String {
        switch self {
        case .completeLevel:
            return "Complete one level successfully"
        case .playGame:
            return "Play one game"
        case .completeThreeGames:
            return "Successfully complete 3 games today"
        }
    }
}

struct DailyQuest: Codable {
    let questType: QuestType
    let date: Date
    var isCompleted: Bool
    var gamesPlayed: Int
    var gamesCompleted: Int
    
    init(questType: QuestType, date: Date) {
        self.questType = questType
        self.date = date
        self.isCompleted = false
        self.gamesPlayed = 0
        self.gamesCompleted = 0
    }
    
    func isSameDay(as otherDate: Date) -> Bool {
        Calendar.current.isDate(date, inSameDayAs: otherDate)
    }
}

