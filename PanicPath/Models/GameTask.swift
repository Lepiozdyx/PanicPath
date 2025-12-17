import Foundation

struct GameTask: Identifiable, Codable, Sendable, Equatable {
    let id: UUID
    let title: String
    let duration: Int
    let correctQuadrant: Quadrant
    var playerQuadrant: Quadrant?
    
    init(id: UUID = UUID(), title: String, duration: Int, correctQuadrant: Quadrant) {
        self.id = id
        self.title = title
        self.duration = duration
        self.correctQuadrant = correctQuadrant
        self.playerQuadrant = nil
    }
    
    var isCorrect: Bool {
        playerQuadrant == correctQuadrant
    }
}

