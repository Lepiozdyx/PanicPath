import Foundation

struct TaskDataProvider {
    static func getAllTasks() -> [GameTask] {
        let doNowTasks = [
            GameTask(title: "File tax return", duration: 120, correctQuadrant: .doNow),
            GameTask(title: "Write report for boss", duration: 90, correctQuadrant: .doNow),
            GameTask(title: "Urgent client call", duration: 15, correctQuadrant: .doNow),
            GameTask(title: "Fix leaking pipe", duration: 180, correctQuadrant: .doNow),
            GameTask(title: "Prepare morning presentation", duration: 60, correctQuadrant: .doNow)
        ]
        
        let planTasks = [
            GameTask(title: "Exercise", duration: 60, correctQuadrant: .plan),
            GameTask(title: "Take training course", duration: 180, correctQuadrant: .plan),
            GameTask(title: "Plan next year vacation", duration: 45, correctQuadrant: .plan),
            GameTask(title: "Update resume and portfolio", duration: 75, correctQuadrant: .plan),
            GameTask(title: "Attend self-development seminar", duration: 120, correctQuadrant: .plan),
            GameTask(title: "Read professional book", duration: 30, correctQuadrant: .plan),
            GameTask(title: "Write blog articles", duration: 90, correctQuadrant: .plan),
            GameTask(title: "Daily meditation", duration: 15, correctQuadrant: .plan)
        ]
        
        let delegateTasks = [
            GameTask(title: "Reply to routine email", duration: 15, correctQuadrant: .delegate),
            GameTask(title: "Order office water", duration: 10, correctQuadrant: .delegate),
            GameTask(title: "Buy cleaning supplies", duration: 20, correctQuadrant: .delegate),
            GameTask(title: "Congratulate colleague", duration: 5, correctQuadrant: .delegate),
            GameTask(title: "Reschedule meeting", duration: 10, correctQuadrant: .delegate),
            GameTask(title: "Sign documents", duration: 20, correctQuadrant: .delegate)
        ]
        
        let deleteTasks = [
            GameTask(title: "Watch new series", duration: 150, correctQuadrant: .delete),
            GameTask(title: "Scroll social media", duration: 45, correctQuadrant: .delete),
            GameTask(title: "Play mobile game", duration: 40, correctQuadrant: .delete),
            GameTask(title: "Discuss gossip", duration: 30, correctQuadrant: .delete),
            GameTask(title: "Search for music", duration: 25, correctQuadrant: .delete),
            GameTask(title: "Browse websites aimlessly", duration: 60, correctQuadrant: .delete)
        ]
        
        return (doNowTasks + planTasks + delegateTasks + deleteTasks).shuffled()
    }
}

