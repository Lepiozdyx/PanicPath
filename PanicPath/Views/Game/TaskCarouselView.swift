import SwiftUI

@Observable
final class DragStateManager {
    var task: GameTask?
    var position: CGPoint = .zero
    var isDragging: Bool = false
    var targetQuadrant: Quadrant?
    
    func reset() {
        task = nil
        position = .zero
        isDragging = false
        targetQuadrant = nil
    }
}

struct TaskCarouselView: View {
    let unplacedTasks: [GameTask]
    let dragStateManager: DragStateManager
    let quadrantFrames: [Quadrant: CGRect]
    let onDrop: (GameTask, Quadrant) -> Void
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(unplacedTasks) { task in
                    TaskCardView(
                        task: task,
                        dragStateManager: dragStateManager,
                        quadrantFrames: quadrantFrames,
                        onDrop: onDrop
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
    }
}

struct TaskCardView: View {
    let task: GameTask
    let dragStateManager: DragStateManager
    let quadrantFrames: [Quadrant: CGRect]
    let onDrop: (GameTask, Quadrant) -> Void
    
    @State private var isDragging = false
    
    var body: some View {
        TaskCardContent(task: task)
            .opacity(isDragging ? 0.3 : 1.0)
            .gesture(
                DragGesture(coordinateSpace: .global)
                    .onChanged { value in
                        if !isDragging {
                            isDragging = true
                            dragStateManager.task = task
                            dragStateManager.isDragging = true
                        }
                        dragStateManager.position = value.location
                        
                        var found: Quadrant?
                        for (quadrant, frame) in quadrantFrames where frame.contains(value.location) {
                            found = quadrant
                            break
                        }
                        dragStateManager.targetQuadrant = found
                    }
                    .onEnded { value in
                        isDragging = false
                        
                        if let quadrant = dragStateManager.targetQuadrant {
                            onDrop(task, quadrant)
                        }
                        
                        dragStateManager.reset()
                    }
            )
            .accessibilityLabel("\(task.title), \(task.duration) minutes")
            .accessibilityHint("Drag to a quadrant to place")
    }
}

struct TaskCardContent: View {
    let task: GameTask
    
    var body: some View {
        VStack(spacing: 0) {
            Text("\(task.duration)m")
                .font(.system(size: 14, weight: .heavy))
                .foregroundStyle(AppColor.textPrimary)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(AppColor.green500)
            
            Text(task.title)
                .font(.system(size: 14, weight: .heavy))
                .foregroundStyle(AppColor.backgroundBase)
                .multilineTextAlignment(.center)
                .lineLimit(3)
                .padding(.horizontal, 4)
                .padding(.bottom, 4)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(width: 110, height: 120)
        .background(AppColor.white500)
        .cornerRadius(AppRadius.sm)
        .elevation()
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var dragStateManager = DragStateManager()
        
        var body: some View {
            TaskCarouselView(
                unplacedTasks: [
                    GameTask(title: "Complete urgent report", duration: 120, correctQuadrant: .doNow),
                    GameTask(title: "Read newsletter", duration: 15, correctQuadrant: .delete),
                    GameTask(title: "Plan next sprint", duration: 60, correctQuadrant: .plan),
                    GameTask(title: "Reply to emails", duration: 30, correctQuadrant: .delegate),
                    GameTask(title: "Schedule meeting", duration: 10, correctQuadrant: .delegate)
                ],
                dragStateManager: dragStateManager,
                quadrantFrames: [:],
                onDrop: { _, _ in }
            )
            .background(AppColor.backgroundBase)
        }
    }
    return PreviewWrapper()
}
