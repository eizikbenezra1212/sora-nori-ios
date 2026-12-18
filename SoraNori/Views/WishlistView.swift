import SwiftUI

struct WishlistView: View {
    @EnvironmentObject private var store: StoreManager
    let onSelectProduct: (Product) -> Void

    var body: some View {
        NavigationStack {
            Group {
                if store.wishlistProducts.isEmpty {
                    emptyState
                } else {
                    ScrollView(showsIndicators: false) {
                        LazyVGrid(
                            columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)],
                            spacing: 18
                        ) {
                            ForEach(store.wishlistProducts) { product in
                                VStack(spacing: 8) {
                                    ProductCardView(product: product) {
                                        onSelectProduct(product)
                                    }
                                    Button {
                                        store.addToBag(product: product, color: product.primaryColor, size: .m)
                                    } label: {
                                        Text("הוספה מהירה לסל")
                                            .font(.system(size: 12, weight: .semibold))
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
                        .padding(16)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .navigationTitle("מועדפים")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "heart")
                .font(.system(size: 36, weight: .light))
                .foregroundStyle(EditorialTheme.sand)
            Text("רשימת המועדפים ריקה")
                .font(EditorialTheme.editorialTitle(20))
                .foregroundStyle(EditorialTheme.charcoal)
            Text("שמרו פריטים שאהבתם מ-OWN Street ומ-OWN Minimal כדי לחזור אליהם בקלות.")
                .font(.system(size: 14))
                .foregroundStyle(EditorialTheme.taupe)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 36)
            Button {
                store.openCatalog()
            } label: {
                Text("מעבר לקטלוג")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(EditorialTheme.alabaster)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 11)
                    .background(Capsule().fill(EditorialTheme.charcoal))
            }
            .padding(.top, 6)
        }
    }
}
