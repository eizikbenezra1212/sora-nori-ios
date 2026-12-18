import SwiftUI

struct ProductCardView: View {
    @EnvironmentObject private var store: StoreManager
    let product: Product
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 8) {
                ZStack(alignment: .topLeading) {
                    EditorialTheme.stoneSurface
                        .aspectRatio(4 / 5, contentMode: .fit)
                        .overlay {
                            Image(product.cardImageName)
                                .resizable()
                                .scaledToFill()
                        }
                        .clipped()
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))

                    HStack {
                        Text(product.collection.title)
                            .font(.system(size: 10, weight: .semibold, design: .serif))
                            .tracking(1.2)
                            .foregroundStyle(product.collection == .minimal ? EditorialTheme.charcoal : EditorialTheme.alabaster)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(
                                Capsule()
                                    .fill(product.collection == .minimal ? EditorialTheme.alabaster.opacity(0.92) : EditorialTheme.charcoal.opacity(0.88))
                            )

                        Spacer()

                        Button {
                            store.toggleWishlist(product.id)
                        } label: {
                            Image(systemName: store.isWishlisted(product.id) ? "heart.fill" : "heart")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(store.isWishlisted(product.id) ? EditorialTheme.charcoal : EditorialTheme.taupe)
                                .frame(width: 30, height: 30)
                                .background(Circle().fill(EditorialTheme.alabaster.opacity(0.92)))
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(8)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(product.hebrewTitle)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(EditorialTheme.charcoal)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)

                    HStack(spacing: 5) {
                        ForEach(product.colors.prefix(4)) { color in
                            Circle()
                                .fill(color.swatchColor)
                                .frame(width: 11, height: 11)
                                .overlay(
                                    Circle()
                                        .stroke(EditorialTheme.hairline, lineWidth: 0.8)
                                )
                        }
                        Spacer()
                        Text(product.gender.label)
                            .font(.system(size: 11))
                            .foregroundStyle(EditorialTheme.taupe)
                    }

                    HStack(spacing: 4) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 9))
                        Text(product.isGraphicEdition ? "רקמת ZQ בחזה + הדפס DTG בגב" : (product.silhouette.isBottom ? "רקמת 3D עדינה" : "רקמת 3D בצד החזה"))
                            .font(.system(size: 10, weight: .medium))
                            .lineLimit(1)
                    }
                    .foregroundStyle(EditorialTheme.sand)

                    HStack(alignment: .firstTextBaseline) {
                        Text("₪\(product.priceNIS)")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(EditorialTheme.charcoal)
                        Spacer()
                        Text("פטור ממכס")
                            .font(.system(size: 10, weight: .medium))
                            .foregroundStyle(EditorialTheme.sage)
                    }
                }
                .padding(.horizontal, 2)
            }
        }
        .buttonStyle(.plain)
    }
}
