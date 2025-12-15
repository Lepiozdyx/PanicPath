import Foundation
import Observation

@Observable
final class SettingsViewModel {
    var settings: Settings
    
    private let storageManager = StorageManager.shared
    
    init() {
        self.settings = storageManager.loadSettings()
    }
    
    func toggleMusic() {
        settings.isMusicEnabled.toggle()
        storageManager.saveSettings(settings)
    }
}

