import SwiftUI

struct SettingsView: View {
    @State private var viewModel = SettingsViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            BackgroundView()
            
            VStack(spacing: 0) {
                HStack {
                    IconButton(systemName: "arrow.left", action:  {
                        dismiss()
                    }, accessibilityLabel: "Back to menu")
                    
                    Spacer()
                }
                .padding()
                
                Spacer()
                
                Panel {
                    HStack {
                        Text("Music")
                            .font(.system(size: 18, weight: .heavy))
                            .foregroundStyle(AppColor.textPrimary)
                        
                        Spacer()
                        
                        Toggle("", isOn: $viewModel.settings.isMusicEnabled)
                            .labelsHidden()
                            .tint(AppColor.green500)
                    }
                    .padding(AppSpacing.xxl)
                }
                .padding()
                .overlay(alignment: .top) {
                    Text("Settings")
                        .panelTitleStyle()
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(AppColor.backgroundSurface)
                        .cornerRadius(AppRadius.pill)
                        .overlay(
                            RoundedRectangle(cornerRadius: AppRadius.pill)
                                .stroke(AppColor.gold500, lineWidth: 2)
                        )
                        .elevation()
                        .offset(y: -12)
                }
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .onChange(of: viewModel.settings.isMusicEnabled) { _, _ in
            viewModel.toggleMusic()
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}

