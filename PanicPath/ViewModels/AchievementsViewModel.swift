import Foundation
import Observation

@Observable
final class AchievementsViewModel {
    var achievements: [Achievement]
    
    private let storageManager = StorageManager.shared
    
    init() {
        self.achievements = storageManager.loadAchievements()
    }
    
    func refresh() {
        achievements = storageManager.loadAchievements()
    }
}

