import SwiftUI

struct MatrixGridView: View {
    @Bindable var gameViewModel: GameViewModel
    @Binding var quadrantFrames: [Quadrant: CGRect]
    let dragPosition: CGPoint?
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                MatrixTileView(
                    quadrant: .doNow,
                    isTargeted: isQuadrantTargeted(.doNow),
                    onFrameChange: { quadrantFrames[.doNow] = $0 }
                )
                MatrixTileView(
                    quadrant: .plan,
                    isTargeted: isQuadrantTargeted(.plan),
                    onFrameChange: { quadrantFrames[.plan] = $0 }
                )
            }
            
            HStack(spacing: 12) {
                MatrixTileView(
                    quadrant: .delegate,
                    isTargeted: isQuadrantTargeted(.delegate),
                    onFrameChange: { quadrantFrames[.delegate] = $0 }
                )
                MatrixTileView(
                    quadrant: .delete,
                    isTargeted: isQuadrantTargeted(.delete),
                    onFrameChange: { quadrantFrames[.delete] = $0 }
                )
            }
        }
        .padding(.horizontal, 18)
    }
    
    private func isQuadrantTargeted(_ quadrant: Quadrant) -> Bool {
        guard let position = dragPosition,
              let frame = quadrantFrames[quadrant] else { return false }
        return frame.contains(position)
    }
}

struct MatrixTileView: View {
    let quadrant: Quadrant
    let isTargeted: Bool
    let onFrameChange: (CGRect) -> Void
    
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
                .stroke(isTargeted ? AppColor.white500 : AppColor.gold500, lineWidth: isTargeted ? 4 : 2)
        )
        .elevation()
        .scaleEffect(isTargeted ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isTargeted)
        .background(
            GeometryReader { geo in
                Color.clear
                    .onAppear { onFrameChange(geo.frame(in: .global)) }
                    .onChange(of: geo.frame(in: .global)) { _, newFrame in
                        onFrameChange(newFrame)
                    }
            }
        )
        .accessibilityLabel("\(quadrant.title) quadrant: \(quadrant.subtitle)")
        .accessibilityHint("Drop a task here to place it")
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var quadrantFrames: [Quadrant: CGRect] = [:]
        
        var body: some View {
            MatrixGridView(
                gameViewModel: {
                    let vm = GameViewModel()
                    vm.gameState.tasks = [
                        GameTask(title: "Complete project", duration: 120, correctQuadrant: .doNow),
                        GameTask(title: "Plan strategy", duration: 90, correctQuadrant: .plan)
                    ]
                    return vm
                }(),
                quadrantFrames: $quadrantFrames,
                dragPosition: nil
            )
            .padding()
            .background(AppColor.backgroundBase)
        }
    }
    return PreviewWrapper()
}
