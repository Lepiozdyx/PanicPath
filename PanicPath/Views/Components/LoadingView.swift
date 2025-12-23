import SwiftUI

struct LoadingView: View {
    @State private var loading: CGFloat = 0
    
    var body: some View {
        ZStack {
            Image(.bgSplash)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 10) {
                Image(.splashicon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150)
                
                Image(.splashtitle)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 220)
            }
            
            VStack {
                Spacer()
                
                Capsule()
                    .foregroundStyle(.gray.opacity(0.4))
                    .frame(maxWidth: 250, maxHeight: 23)
                    .overlay {
                        Capsule()
                            .stroke(.red, lineWidth: 1.5)
                    }
                    .overlay(alignment: .leading) {
                        Capsule()
                            .foregroundStyle(.yellow)
                            .frame(width: 247 * loading, height: 20)
                            .padding(.horizontal, 1)
                    }
                    .overlay {
                        Text("Loading...")
                            .font(.system(size: 10, weight: .heavy))
                            .foregroundStyle(AppColor.textPrimary)
                    }
            }
            .padding()
        }
        .onAppear {
            withAnimation(.linear(duration: 3)) {
                loading = 1
            }
        }
    }
}

#Preview {
    LoadingView()
}
