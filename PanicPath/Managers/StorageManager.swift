import Foundation

final class StorageManager {
    static let shared = StorageManager()
    
    private let userDefaults = UserDefaults.standard
    private let achievementsKey = "achievements"
    private let dailyQuestKey = "dailyQuest"
    private let settingsKey = "settings"
    
    private init() {}
    
    func saveAchievements(_ achievements: [Achievement]) {
        if let encoded = try? JSONEncoder().encode(achievements) {
            userDefaults.set(encoded, forKey: achievementsKey)
        }
    }
    
    func loadAchievements() -> [Achievement] {
        guard let data = userDefaults.data(forKey: achievementsKey),
              let savedAchievements = try? JSONDecoder().decode([Achievement].self, from: data) else {
            return Achievement.all
        }
        
        let achievementsDict = Dictionary(uniqueKeysWithValues: savedAchievements.map { ($0.id, $0.isUnlocked) })
        
        return Achievement.all.map { achievement in
            Achievement(
                id: achievement.id,
                title: achievement.title,
                description: achievement.description,
                iconName: achievement.iconName,
                isUnlocked: achievementsDict[achievement.id] ?? false
            )
        }
    }
    
    func saveDailyQuest(_ quest: DailyQuest) {
        if let encoded = try? JSONEncoder().encode(quest) {
            userDefaults.set(encoded, forKey: dailyQuestKey)
        }
    }
    
    func loadDailyQuest() -> DailyQuest? {
        guard let data = userDefaults.data(forKey: dailyQuestKey),
              let quest = try? JSONDecoder().decode(DailyQuest.self, from: data) else {
            return nil
        }
        return quest
    }
    
    func saveSettings(_ settings: Settings) {
        if let encoded = try? JSONEncoder().encode(settings) {
            userDefaults.set(encoded, forKey: settingsKey)
        }
    }
    
    func loadSettings() -> Settings {
        guard let data = userDefaults.data(forKey: settingsKey),
              let settings = try? JSONDecoder().decode(Settings.self, from: data) else {
            return Settings()
        }
        return settings
    }
}

