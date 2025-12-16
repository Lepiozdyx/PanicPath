import SwiftUI

struct MatrixGridView: View {
    @Bindable var gameViewModel: GameViewModel
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                MatrixTileView(quadrant: .doNow, gameViewModel: gameViewModel)
                MatrixTileView(quadrant: .plan, gameViewModel: gameViewModel)
            }
            
            HStack(spacing: 12) {
                MatrixTileView(quadrant: .delegate, gameViewModel: gameViewModel)
                MatrixTileView(quadrant: .delete, gameViewModel: gameViewModel)
            }
        }
        .padding(.horizontal, 18)
    }
}

struct MatrixTileView: View {
    let quadrant: Quadrant
    @Bindable var gameViewModel: GameViewModel
    
    private var hasSelectedTask: Bool {
        gameViewModel.gameState.selectedTaskId != nil
    }
    
    var body: some View {
        VStack(spacing: 6) {
            Text(quadrant.title)
                .tileTitleStyle()
            
            Text(quadrant.subtitle)
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundStyle(AppColor.whiteAlpha85)
                .textShadow()
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .padding(12)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .aspectRatio(1, contentMode: .fit)
        .background(quadrant.color)
        .cornerRadius(AppRadius.tile)
        .overlay(
            RoundedRectangle(cornerRadius: AppRadius.tile)
                .stroke(hasSelectedTask ? AppColor.white500 : AppColor.gold500, lineWidth: hasSelectedTask ? 4 : 2)
        )
        .elevation()
        .scaleEffect(hasSelectedTask ? 1.02 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: hasSelectedTask)
        .onTapGesture {
            gameViewModel.placeSelectedTask(in: quadrant)
        }
        .accessibilityLabel("\(quadrant.title) quadrant: \(quadrant.subtitle)")
        .accessibilityHint(hasSelectedTask ? "Tap to place selected task" : "Select a task first")
    }
}

#Preview {
    MatrixGridView(gameViewModel: {
        let vm = GameViewModel()
        vm.gameState.tasks = [
            GameTask(title: "Complete project", duration: 120, correctQuadrant: .doNow),
            GameTask(title: "Plan strategy", duration: 90, correctQuadrant: .plan)
        ]
        vm.gameState.selectedTaskId = vm.gameState.tasks.first?.id
        return vm
    }())
    .padding()
    .background(AppColor.backgroundBase)
}
