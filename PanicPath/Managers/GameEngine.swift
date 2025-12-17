import Foundation

final class GameEngine {
    func getTimeCostMultiplier(for quadrant: Quadrant) -> Double {
        switch quadrant {
        case .doNow: return 0.6
        case .plan: return 0.2
        case .delegate: return 0.05
        case .delete: return 0.0
        }
    }
    
    func calculatePenalty(task: GameTask, placement: Quadrant) -> Int {
        let isCorrectPlacement = task.correctQuadrant == placement
        let isImportantTask = task.correctQuadrant == .doNow || task.correctQuadrant == .plan
        
        if placement == .doNow && task.duration > 60 && !isCorrectPlacement {
            return Int(Double(task.duration) * 0.2)
        }
        
        if isImportantTask && placement == .delegate && !isCorrectPlacement {
            return Int(Double(task.duration) * 0.5)
        }
        
        if isImportantTask && placement == .delete && !isCorrectPlacement {
            return Int(Double(task.duration) * 1.0)
        }
        
        return 0
    }
    
    func checkAchievements(gameState: GameState, currentAchievements: [Achievement]) -> [Achievement] {
        var updatedAchievements = currentAchievements
        
        for index in updatedAchievements.indices {
            if updatedAchievements[index].isUnlocked {
                continue
            }
            
            switch updatedAchievements[index].id {
            case "precise_strategist":
                if gameState.consecutiveCorrect >= 20 {
                    updatedAchievements[index].isUnlocked = true
                }
                
            case "cool_headed":
                if gameState.timeBank > 250 && gameState.isGameOver {
                    updatedAchievements[index].isUnlocked = true
                }
                
            case "matrix_master":
                if gameState.mistakes == 0 && gameState.allTasksPlaced && gameState.isGameOver {
                    updatedAchievements[index].isUnlocked = true
                }
                
            case "fast_analyst":
                if let startTime = gameState.startTime, gameState.allTasksPlaced {
                    let elapsed = Date().timeIntervalSince(startTime)
                    if elapsed < 30 && gameState.isGameOver {
                        updatedAchievements[index].isUnlocked = true
                    }
                }
                
            case "stress_minimalist":
                if gameState.totalPenalties == 0 && gameState.allTasksPlaced && gameState.isGameOver {
                    updatedAchievements[index].isUnlocked = true
                }
                
            default:
                break
            }
        }
        
        return updatedAchievements
    }
    
    func updateDailyQuest(_ quest: DailyQuest, gameCompleted: Bool) -> DailyQuest {
        var updatedQuest = quest
        updatedQuest.gamesPlayed += 1
        
        if gameCompleted {
            updatedQuest.gamesCompleted += 1
        }
        
        switch quest.questType {
        case .completeLevel:
            if gameCompleted {
                updatedQuest.isCompleted = true
            }
        case .playGame:
            updatedQuest.isCompleted = true
        case .completeThreeGames:
            if updatedQuest.gamesCompleted >= 3 {
                updatedQuest.isCompleted = true
            }
        }
        
        return updatedQuest
    }
}

