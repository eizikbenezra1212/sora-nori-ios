import SwiftUI

struct RootTabView: View {
    @EnvironmentObject private var store: StoreManager
    @State private var selectedProduct: Product?

    var body: some View {
        TabView(selection: $store.selectedTab) {
            HomeView(onSelectProduct: { selectedProduct = $0 })
                .tabItem {
                    Label("בית", systemImage: "house")
                }
                .tag(0)

            CatalogView(onSelectProduct: { selectedProduct = $0 })
                .tabItem {
                    Label("קטלוג", systemImage: "square.grid.2x2")
                }
                .tag(1)

            WishlistView(onSelectProduct: { selectedProduct = $0 })
                .tabItem {
                    Label("מועדפים", systemImage: "heart")
                }
                .tag(2)

            BagView()
                .tabItem {
                    Label("סל קניות", systemImage: "bag")
                }
                .badge(store.totalBagQuantity > 0 ? store.totalBagQuantity : 0)
                .tag(3)
        }
        .tint(EditorialTheme.charcoal)
        .onChange(of: store.selectedTab) { _, newTab in
            store.handleTabSelection(newTab)
        }
        .sheet(isPresented: $store.showAccessibilitySheet) {
            AccessibilitySettingsView()
        }
        .sheet(item: $selectedProduct) { product in
            ProductDetailView(product: product)
                .environmentObject(store)
                .environment(\.layoutDirection, .rightToLeft)
                .environment(\.locale, Locale(identifier: "he_IL"))
        }
    }
}
