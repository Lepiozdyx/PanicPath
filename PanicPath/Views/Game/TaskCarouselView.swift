import SwiftUI

struct DragState {
    var task: GameTask?
    var position: CGPoint = .zero
    var isDragging: Bool = false
}

struct TaskCarouselView: View {
    @Bindable var gameViewModel: GameViewModel
    @Binding var dragState: DragState
    let quadrantFrames: [Quadrant: CGRect]
    
    var unplacedTasks: [GameTask] {
        gameViewModel.gameState.tasks.filter { $0.playerQuadrant == nil }
    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(unplacedTasks) { task in
                    TaskCardView(
                        task: task,
                        dragState: $dragState,
                        quadrantFrames: quadrantFrames,
                        onDrop: { quadrant in
                            gameViewModel.placeTask(task, in: quadrant)
                        }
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
    @Binding var dragState: DragState
    let quadrantFrames: [Quadrant: CGRect]
    let onDrop: (Quadrant) -> Void
    
    @State private var cardFrame: CGRect = .zero
    
    private var isDragging: Bool {
        dragState.task?.id == task.id && dragState.isDragging
    }
    
    var body: some View {
        TaskCardContent(task: task)
            .opacity(isDragging ? 0.3 : 1.0)
            .background(
                GeometryReader { geo in
                    Color.clear.onAppear {
                        cardFrame = geo.frame(in: .global)
                    }
                }
            )
            .gesture(
                DragGesture(coordinateSpace: .global)
                    .onChanged { value in
                        if !dragState.isDragging {
                            dragState.task = task
                            dragState.isDragging = true
                        }
                        dragState.position = value.location
                    }
                    .onEnded { value in
                        let dropPoint = value.location
                        
                        for (quadrant, frame) in quadrantFrames {
                            if frame.contains(dropPoint) {
                                onDrop(quadrant)
                                break
                            }
                        }
                        
                        dragState.task = nil
                        dragState.isDragging = false
                        dragState.position = .zero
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
        @State private var dragState = DragState()
        
        var body: some View {
            TaskCarouselView(
                gameViewModel: {
                    let vm = GameViewModel()
                    vm.gameState.tasks = [
                        GameTask(title: "Complete urgent report", duration: 120, correctQuadrant: .doNow),
                        GameTask(title: "Read newsletter", duration: 15, correctQuadrant: .delete),
                        GameTask(title: "Plan next sprint", duration: 60, correctQuadrant: .plan),
                        GameTask(title: "Reply to emails", duration: 30, correctQuadrant: .delegate),
                        GameTask(title: "Schedule meeting", duration: 10, correctQuadrant: .delegate)
                    ]
                    return vm
                }(),
                dragState: $dragState,
                quadrantFrames: [:]
            )
            .background(AppColor.backgroundBase)
        }
    }
    return PreviewWrapper()
}
