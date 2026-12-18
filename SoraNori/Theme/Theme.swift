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
    var cornerRadius: CGFloat = 16
    func body(content: Content) -> some View {
        content
            .background(EditorialTheme.cardWhite)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(EditorialTheme.hairline, lineWidth: 1)
            )
    }
}

extension View {
    func editorialCard(cornerRadius: CGFloat = 16) -> some View {
        modifier(EditorialCardModifier(cornerRadius: cornerRadius))
    }
}
