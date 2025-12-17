import SwiftUI

struct MatrixGridView: View {
    @Binding var quadrantFrames: [Quadrant: CGRect]
    let targetQuadrant: Quadrant?
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                MatrixTileView(
                    quadrant: .doNow,
                    isTargeted: targetQuadrant == .doNow,
                    onFrameChange: { quadrantFrames[.doNow] = $0 }
                )
                MatrixTileView(
                    quadrant: .plan,
                    isTargeted: targetQuadrant == .plan,
                    onFrameChange: { quadrantFrames[.plan] = $0 }
                )
            }
            
            HStack(spacing: 12) {
                MatrixTileView(
                    quadrant: .delegate,
                    isTargeted: targetQuadrant == .delegate,
                    onFrameChange: { quadrantFrames[.delegate] = $0 }
                )
                MatrixTileView(
                    quadrant: .delete,
                    isTargeted: targetQuadrant == .delete,
                    onFrameChange: { quadrantFrames[.delete] = $0 }
                )
            }
        }
        .padding(.horizontal, 18)
    }
}

struct MatrixTileView: View {
    let quadrant: Quadrant
    let isTargeted: Bool
    let onFrameChange: (CGRect) -> Void
    
    @State private var scale: CGFloat = 1.0
    
    var body: some View {
        VStack(spacing: 6) {
            Text(quadrant.title)
                .panelTitleStyle()
            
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
        .scaleEffect(scale)
        .background(
            GeometryReader { geo in
                Color.clear
                    .onAppear { onFrameChange(geo.frame(in: .global)) }
                    .onChange(of: geo.frame(in: .global)) { _, newFrame in
                        onFrameChange(newFrame)
                    }
            }
        )
        .onChange(of: isTargeted) { _, newValue in
            withAnimation(.easeInOut(duration: 0.2)) {
                scale = newValue ? 1.05 : 1.0
            }
        }
        .accessibilityLabel("\(quadrant.title) quadrant: \(quadrant.subtitle)")
        .accessibilityHint("Drop a task here to place it")
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var quadrantFrames: [Quadrant: CGRect] = [:]
        
        var body: some View {
            MatrixGridView(
                quadrantFrames: $quadrantFrames,
                targetQuadrant: nil
            )
            .padding()
            .background(AppColor.backgroundBase)
        }
    }
    return PreviewWrapper()
}
