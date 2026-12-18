import SwiftUI

#if DEBUG
enum ScreenshotScreen: String {
    case home
    case catalog
    case product_detail
    case size_guide
    case bag
    case graphic_detail
    case graphic_catalog
    case women_catalog
}

enum ScreenshotLaunch {
    static var screen: ScreenshotScreen? {
        let args = ProcessInfo.processInfo.arguments
        guard let idx = args.firstIndex(of: "--screenshot-screen"), idx + 1 < args.count else { return nil }
        return ScreenshotScreen(rawValue: args[idx + 1])
    }
}

struct ScreenshotRootView: View {
    @EnvironmentObject private var store: StoreManager
    let screen: ScreenshotScreen

    var body: some View {
        Group {
            switch screen {
            case .home:
                tabShell(selection: 0)
            case .catalog:
                tabShell(selection: 1)
            case .product_detail:
                ProductDetailView(product: CatalogData.products[4])
            case .size_guide:
                SizeGuideView(silhouette: .oversize, garmentName: "חולצת אוברסייז כותנה כבדה")
            case .bag:
                tabShell(selection: 3)
            case .graphic_detail:
                if let p = CatalogData.product(byId: "graphic-wing") {
                    ProductDetailView(product: p)
                }
            case .graphic_catalog:
                tabShell(selection: 1)
            case .women_catalog:
                tabShell(selection: 1)
            }
        }
        .onAppear {
            if screen == .bag {
                store.seedForScreenshotBag()
            }
            if screen == .graphic_catalog {
                store.catalogCollectionFilter = .graphic
            }
            if screen == .women_catalog {
                store.catalogCollectionFilter = nil
                store.catalogGenderFilter = .women
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .environment(\.locale, Locale(identifier: "he_IL"))
    }

    private func tabShell(selection: Int) -> some View {
        TabView(selection: .constant(selection)) {
            HomeView(onSelectProduct: { _ in })
                .tabItem { Label("בית", systemImage: "house") }
                .tag(0)
            CatalogView(onSelectProduct: { _ in })
                .tabItem { Label("קטלוג", systemImage: "square.grid.2x2") }
                .tag(1)
            WishlistView(onSelectProduct: { _ in })
                .tabItem { Label("מועדפים", systemImage: "heart") }
                .tag(2)
            BagView()
                .tabItem { Label("סל קניות", systemImage: "bag") }
                .badge(store.totalBagQuantity > 0 ? store.totalBagQuantity : 0)
                .tag(3)
        }
        .tint(EditorialTheme.charcoal)
    }
}
#endif
