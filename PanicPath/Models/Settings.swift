import Foundation

struct Settings: Codable {
    var isMusicEnabled: Bool
    
    init() {
        self.isMusicEnabled = true
    }
}

