import SwiftUI

struct Panel<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(18)
            .background(AppColor.backgroundSurface)
            .cornerRadius(AppRadius.panel)
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.panel)
                    .stroke(AppColor.gold500, lineWidth: 2)
            )
            .elevation2()
    }
}
#Preview {
    Panel {
        CTAButton(title: "Play", action: {})
            .padding()
    }
    .padding()
}
