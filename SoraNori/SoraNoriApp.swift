import SwiftUI

@main
struct SoraNoriApp: App {
    @StateObject private var store = StoreManager()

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
            .preferredColorScheme(.light)
        }
    }
}
