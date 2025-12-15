import Foundation

struct Achievement: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let iconName: String
    var isUnlocked: Bool
    
    static let all: [Achievement] = [
        Achievement(
            id: "precise_strategist",
            title: "Precise Strategist",
            description: "Correctly distribute 20 tasks in a row without errors",
            iconName: "img/achi1",
            isUnlocked: false
        ),
        Achievement(
            id: "cool_headed",
            title: "Cool-Headed",
            description: "Complete round with more than 50% of Time Bank remaining",
            iconName: "img/achi2",
            isUnlocked: false
        ),
        Achievement(
            id: "matrix_master",
            title: "Matrix Master",
            description: "Complete one round with perfect placement of all tasks",
            iconName: "img/achi3",
            isUnlocked: false
        ),
        Achievement(
            id: "fast_analyst",
            title: "Fast Analyst",
            description: "Distribute all tasks in less than 30 seconds",
            iconName: "img/achi4",
            isUnlocked: false
        ),
        Achievement(
            id: "stress_minimalist",
            title: "Stress Minimalist",
            description: "Do not receive any penalties per round",
            iconName: "img/achi5",
            isUnlocked: false
        )
    ]
}

