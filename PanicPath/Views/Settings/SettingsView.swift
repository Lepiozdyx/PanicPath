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
                .padding(.horizontal, 18)
                .padding(.top, 18)
                
                ZStack {
                    Text("SETTINGS")
                        .panelTitleStyle()
                        .padding(.horizontal, 24)
                        .padding(.vertical, 14)
                        .background(AppColor.backgroundSurface)
                        .cornerRadius(AppRadius.pill)
                        .overlay(
                            RoundedRectangle(cornerRadius: AppRadius.pill)
                                .stroke(AppColor.gold500, lineWidth: 2)
                        )
                        .elevation1()
                }
                .padding(.top, 20)
                
                Spacer()
                
                Panel {
                    HStack {
                        HStack(spacing: 12) {
                            Image(systemName: "music.note")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundStyle(AppColor.gold500)
                            
                            Text("Music")
                                .font(.system(size: 18, weight: .heavy, design: .rounded))
                                .foregroundStyle(AppColor.textPrimary)
                        }
                        
                        Spacer()
                        
                        Toggle("", isOn: $viewModel.settings.isMusicEnabled)
                            .labelsHidden()
                            .tint(AppColor.green500)
                    }
                }
                .padding(.horizontal, 24)
                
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

