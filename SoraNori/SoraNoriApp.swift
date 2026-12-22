import SwiftUI

@main
struct SoraNoriApp: App {
    @StateObject private var store = StoreManager()
    @AppStorage(AccessibilityKeys.textSize) private var textSizeRaw: String = AccessibilityTextSize.regular.rawValue
    @AppStorage(AccessibilityKeys.highContrast) private var highContrast: Bool = false
    @AppStorage(AccessibilityKeys.reduceMotion) private var reduceMotion: Bool = false
    @Environment(\.accessibilityReduceMotion) private var systemReduceMotion

    private var textScale: CGFloat {
        (AccessibilityTextSize(rawValue: textSizeRaw) ?? .regular).scale
    }

    var body: some Scene {
        WindowGroup {
            Group {
                #if DEBUG
                if let screen = ScreenshotLaunch.screen {
                    ScreenshotRootView(screen: screen)
                        .environmentObject(store)
                } else {
                    RootTabView()
                        .environmentObject(store)
                }
                #else
                RootTabView()
                    .environmentObject(store)
                #endif
            }
            .environment(\.layoutDirection, .rightToLeft)
            .environment(\.locale, Locale(identifier: "he_IL"))
            .environment(\.zqTextScale, textScale)
            .environment(\.zqHighContrast, highContrast)
            .environment(\.zqReduceMotion, reduceMotion || systemReduceMotion)
            .dynamicTypeSize(textSizeRaw == AccessibilityTextSize.extraLarge.rawValue ? .xxLarge : (textSizeRaw == AccessibilityTextSize.large.rawValue ? .xLarge : .large))
            .transaction { t in
                if reduceMotion || systemReduceMotion {
                    t.animation = nil
                }
            }
            .preferredColorScheme(.light)
        }
    }
}
