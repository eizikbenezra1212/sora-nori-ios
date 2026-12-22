import SwiftUI

enum EditorialTheme {
    static let alabaster = Color(hex: "FAF8F5")
    static let stoneSurface = Color(hex: "EFECE6")
    static let cardWhite = Color(hex: "FFFFFF")
    static let charcoal = Color(hex: "141414")
    static let sand = Color(hex: "B89F82")
    static let sandSoft = Color(hex: "E8DFD3")
    static let taupe = Color(hex: "736B60")
    static let hairline = Color(hex: "E4DED5")
    static let sage = Color(hex: "2E6F4E")
    static let sageSoft = Color(hex: "E8F2EC")
    static let amber = Color(hex: "9A671F")
    static let amberSoft = Color(hex: "FBF2E3")

    static func editorialTitle(_ size: CGFloat = 24, weight: Font.Weight = .medium) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }

    static func body(_ size: CGFloat = 15, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    // High-contrast palette (used when "ניגודיות גבוהה" is on)
    static let hcSecondaryText = Color(hex: "2B2620")
    static let hcBorder = Color(hex: "4A433A")
    static let hcAccent = Color(hex: "5C4526")

    static func border(_ highContrast: Bool) -> Color {
        highContrast ? hcBorder : hairline
    }
}

// MARK: - Accessibility preferences (persisted with @AppStorage)

enum AccessibilityTextSize: String, CaseIterable, Identifiable {
    case regular
    case large
    case extraLarge

    var id: String { rawValue }

    var title: String {
        switch self {
        case .regular: return "רגיל"
        case .large: return "גדול"
        case .extraLarge: return "גדול מאוד"
        }
    }

    var scale: CGFloat {
        switch self {
        case .regular: return 1.0
        case .large: return 1.2
        case .extraLarge: return 1.4
        }
    }
}

enum AccessibilityKeys {
    static let textSize = "zq.accessibility.textSize"
    static let highContrast = "zq.accessibility.highContrast"
    static let reduceMotion = "zq.accessibility.reduceMotion"
}

private struct ZQTextScaleKey: EnvironmentKey {
    static let defaultValue: CGFloat = 1.0
}

private struct ZQHighContrastKey: EnvironmentKey {
    static let defaultValue: Bool = false
}

private struct ZQReduceMotionKey: EnvironmentKey {
    static let defaultValue: Bool = false
}

extension EnvironmentValues {
    /// Multiplier applied to every app font (accessibility text size)
    var zqTextScale: CGFloat {
        get { self[ZQTextScaleKey.self] }
        set { self[ZQTextScaleKey.self] = newValue }
    }

    var zqHighContrast: Bool {
        get { self[ZQHighContrastKey.self] }
        set { self[ZQHighContrastKey.self] = newValue }
    }

    /// True when the in-app reduce-motion option or the system setting is on
    var zqReduceMotion: Bool {
        get { self[ZQReduceMotionKey.self] }
        set { self[ZQReduceMotionKey.self] = newValue }
    }
}

/// Font that respects the in-app accessibility text size
private struct ZQFontModifier: ViewModifier {
    @Environment(\.zqTextScale) private var scale
    let size: CGFloat
    let weight: Font.Weight
    let design: Font.Design

    func body(content: Content) -> some View {
        content.font(.system(size: size * scale, weight: weight, design: design))
    }
}

/// Secondary (muted) text color that becomes dark in high-contrast mode
private struct ZQSecondaryTextModifier: ViewModifier {
    @Environment(\.zqHighContrast) private var highContrast
    let normal: Color

    func body(content: Content) -> some View {
        content.foregroundStyle(highContrast ? EditorialTheme.hcSecondaryText : normal)
    }
}

extension View {
    func zqFont(size: CGFloat, weight: Font.Weight = .regular, design: Font.Design = .default) -> some View {
        modifier(ZQFontModifier(size: size, weight: weight, design: design))
    }

    func zqEditorialTitle(_ size: CGFloat = 24, weight: Font.Weight = .medium) -> some View {
        modifier(ZQFontModifier(size: size, weight: weight, design: .serif))
    }

    /// Muted text (taupe by default) — darkened automatically in high-contrast mode
    func zqSecondaryText(_ normal: Color = EditorialTheme.taupe) -> some View {
        modifier(ZQSecondaryTextModifier(normal: normal))
    }
}

extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&int)
        let r, g, b: UInt64
        switch cleaned.count {
        case 6:
            (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (20, 20, 20)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255.0,
            green: Double(g) / 255.0,
            blue: Double(b) / 255.0,
            opacity: 1.0
        )
    }
}

struct EditorialCardModifier: ViewModifier {
    @Environment(\.zqHighContrast) private var highContrast
    var cornerRadius: CGFloat = 16
    func body(content: Content) -> some View {
        content
            .background(EditorialTheme.cardWhite)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(EditorialTheme.border(highContrast), lineWidth: highContrast ? 1.5 : 1)
            )
    }
}

extension View {
    func editorialCard(cornerRadius: CGFloat = 16) -> some View {
        modifier(EditorialCardModifier(cornerRadius: cornerRadius))
    }
}
