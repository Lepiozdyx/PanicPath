import SwiftUI

struct TaskCarouselView: View {
    @Bindable var gameViewModel: GameViewModel
    
    var unplacedTasks: [GameTask] {
        gameViewModel.gameState.tasks.filter { $0.playerQuadrant == nil }
    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(unplacedTasks) { task in
                    TaskCardView(task: task, gameViewModel: gameViewModel)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .frame(height: 120)
    }
}

struct TaskCardView: View {
    let task: GameTask
    @Bindable var gameViewModel: GameViewModel
    
    private var isSelected: Bool {
        gameViewModel.gameState.selectedTaskId == task.id
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("\(task.duration)m")
                    .font(.system(size: 14, weight: .heavy, design: .rounded))
                    .foregroundStyle(AppColor.textPrimary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(AppColor.green500)
                    .cornerRadius(8)
                    .padding([.leading, .top], 10)
                
                Spacer()
            }
            
            Text(task.title)
                .font(.system(size: 16, weight: .heavy, design: .rounded))
                .foregroundStyle(AppColor.backgroundBase)
                .multilineTextAlignment(.center)
                .lineLimit(3)
                .padding(.horizontal, 12)
                .padding(.bottom, 10)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(width: 140, height: 86)
        .background(AppColor.white500)
        .cornerRadius(AppRadius.lg)
        .overlay(
            RoundedRectangle(cornerRadius: AppRadius.lg)
                .stroke(isSelected ? AppColor.gold500 : Color.clear, lineWidth: 3)
        )
        .elevation1()
        .scaleEffect(isSelected ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
        .onTapGesture {
            gameViewModel.selectTask(task)
        }
        .accessibilityLabel("\(task.title), \(task.duration) minutes")
        .accessibilityHint("Tap to select, then tap a quadrant to place")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
