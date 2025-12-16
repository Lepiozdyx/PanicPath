import SwiftUI

struct SettingsView: View {
    @ObservedObject private var sound = SoundManager.shared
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
                        
                        Toggle("", isOn: $sound.isMusicOn)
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
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}

