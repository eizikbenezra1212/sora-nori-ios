import SwiftUI

struct WishlistView: View {
    @EnvironmentObject private var store: StoreManager
    let onSelectProduct: (Product) -> Void

    private var gender: GenderFilter {
        store.catalogGenderFilter == .women ? .women : .men
    }

    private var genderTitle: String { gender == .women ? "נשים" : "גברים" }

    /// Saved items of the selected gender only (men and women are never shown together)
    private var visibleWishlist: [Product] {
        store.wishlistProducts.filter { $0.gender.matches(gender) }
    }

    var body: some View {
        NavigationStack {
            Group {
                if visibleWishlist.isEmpty {
                    emptyState
                } else {
                    ScrollView(showsIndicators: false) {
                      VStack(alignment: .leading, spacing: 14) {
                        GenderSelectorView()
                        LazyVGrid(
                            columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)],
                            spacing: 18
                        ) {
                            ForEach(visibleWishlist) { product in
                                VStack(spacing: 8) {
                                    ProductCardView(product: product) {
                                        onSelectProduct(product)
                                    }
                                    Button {
                                        store.addToBag(product: product, color: product.primaryColor, size: .m)
                                    } label: {
                                        Text("הוספה מהירה לסל")
                                            .zqFont(size: 12, weight: .semibold)
                                            .foregroundStyle(EditorialTheme.charcoal)
                                            .frame(maxWidth: .infinity)
                                            .padding(.vertical, 8)
                                            .background(
                                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                                    .fill(EditorialTheme.stoneSurface)
                                            )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                      }
                      .padding(16)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .navigationTitle("מועדפים · \(genderTitle)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    AccessibilityHeaderButton()
                }
            }
            .safeAreaInset(edge: .top) {
                if visibleWishlist.isEmpty {
                    GenderSelectorView()
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(EditorialTheme.alabaster)
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "heart")
                .zqFont(size: 36, weight: .light)
                .zqSecondaryText(EditorialTheme.sand)
            Text("אין פריטי \(genderTitle) במועדפים")
                .zqEditorialTitle(20)
                .foregroundStyle(EditorialTheme.charcoal)
            Text("שמרו פריטים שאהבתם מ-ZQ Street ומ-ZQ Minimal כדי לחזור אליהם בקלות.")
                .zqFont(size: 14)
                .zqSecondaryText()
                .multilineTextAlignment(.center)
                .padding(.horizontal, 36)
            Button {
                store.openCatalog()
            } label: {
                Text("מעבר לקטלוג")
                    .zqFont(size: 14, weight: .semibold)
                    .foregroundStyle(EditorialTheme.alabaster)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 11)
                    .background(Capsule().fill(EditorialTheme.charcoal))
            }
            .padding(.top, 6)
        }
    }
}
