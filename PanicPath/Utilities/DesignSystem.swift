import SwiftUI

enum AppColor {
    static let backgroundBase = Color(hex: "#21263D")
    static let backgroundSurface = Color(hex: "#3B3F5B")
    static let backgroundSurfaceElevated = Color(hex: "#444863")
    static let overlayDim = Color.black.opacity(0.55)
    
    static let gold400 = Color(hex: "#F1C453")
    static let gold500 = Color(hex: "#F6C23E")
    static let gold600 = Color(hex: "#D6A62F")
    
    static let textPrimary = Color.white
    static let textSecondary = Color(hex: "#D9DEFF")
    static let textMuted = Color(hex: "#B7BCD8")
    static let textOnBright = Color(hex: "#1B1E2F")
    
    static let green500 = Color(hex: "#39C55B")
    static let green600 = Color(hex: "#2FA24B")
    
    static let yellow500 = Color(hex: "#FFC62C")
    static let yellow600 = Color(hex: "#E8AD18")
    
    static let red500 = Color(hex: "#D9342B")
    static let red600 = Color(hex: "#B52A23")
    
    static let blue500 = Color(hex: "#6C79D9")
    static let blue600 = Color(hex: "#5965C7")
    
    static let white500 = Color.white
    static let whiteAlpha85 = Color.white.opacity(0.85)
}

enum AppRadius {
    static let xs: CGFloat = 8
    static let sm: CGFloat = 12
    static let md: CGFloat = 18
    static let lg: CGFloat = 24
    static let xl: CGFloat = 28
    static let menuButton: CGFloat = 10
    static let panel: CGFloat = 24
    static let tile: CGFloat = 22
    static let iconButton: CGFloat = 14
    static let pill: CGFloat = 16
}

enum AppSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let xxl: CGFloat = 40
    
    static let screenPaddingHorizontal: CGFloat = 24
    static let screenPaddingVertical: CGFloat = 24
    static let sectionSpacing: CGFloat = 20
    static let stackSpacingDefault: CGFloat = 18
    static let buttonStackSpacing: CGFloat = 18
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct OutlinedTextModifier: ViewModifier {
    let outlineColor: Color
    let outlineWidth: CGFloat
    
    func body(content: Content) -> some View {
        content
            .shadow(color: outlineColor, radius: 0, x: -outlineWidth, y: -outlineWidth)
            .shadow(color: outlineColor, radius: 0, x: outlineWidth, y: -outlineWidth)
            .shadow(color: outlineColor, radius: 0, x: -outlineWidth, y: outlineWidth)
            .shadow(color: outlineColor, radius: 0, x: outlineWidth, y: outlineWidth)
    }
}

extension View {
    func outlinedText(color: Color = AppColor.backgroundBase, width: CGFloat = 2) -> some View {
        modifier(OutlinedTextModifier(outlineColor: color, outlineWidth: width))
    }
    
    func elevation1() -> some View {
        shadow(color: .black.opacity(0.25), radius: 10, x: 0, y: 6)
    }
    
    func elevation2() -> some View {
        shadow(color: .black.opacity(0.35), radius: 16, x: 0, y: 10)
    }
    
    func textShadow() -> some View {
        shadow(color: .black.opacity(0.35), radius: 2, x: 0, y: 2)
    }
}

struct ScreenTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.system(size: 34, weight: .heavy, design: .default))
            .foregroundStyle(AppColor.textPrimary)
            .textShadow()
    }
}

struct PanelTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.system(size: 22, weight: .heavy, design: .default))
            .foregroundStyle(AppColor.textPrimary)
            .textShadow()
    }
}

struct MenuButtonTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.system(size: 34, weight: .heavy, design: .default))
            .foregroundStyle(AppColor.textPrimary)
            .outlinedText(color: AppColor.backgroundBase, width: 1)
            .textShadow()
    }
}

struct TileTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.system(size: 24, weight: .heavy, design: .default))
            .foregroundStyle(AppColor.textPrimary)
            .outlinedText(color: AppColor.backgroundBase, width: 1.5)
            .textShadow()
    }
}

extension View {
    func screenTitleStyle() -> some View {
        modifier(ScreenTitleStyle())
    }
    
    func panelTitleStyle() -> some View {
        modifier(PanelTitleStyle())
    }
    
    func menuButtonTitleStyle() -> some View {
        modifier(MenuButtonTitleStyle())
    }
    
    func tileTitleStyle() -> some View {
        modifier(TileTitleStyle())
    }
}

