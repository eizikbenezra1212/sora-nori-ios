import SwiftUI
import UIKit

struct ProductDetailView: View {
    @EnvironmentObject private var store: StoreManager
    @Environment(\.dismiss) private var dismiss

    let product: Product
    @State private var selectedColor: GarmentColor
    @State private var selectedSize: GarmentSize
    @State private var showSizeGuide: Bool = false
    @State private var addedToast: Bool = false
    @State private var showBackArtwork: Bool = true

    init(product: Product, initialShowSizeGuide: Bool = false) {
        self.product = product
        _selectedColor = State(initialValue: product.primaryColor)
        _selectedSize = State(initialValue: product.defaultSize)
        _showSizeGuide = State(initialValue: initialShowSizeGuide)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 14) {
                        garmentHero
                        titleAndPrice
                        colorSelector
                        sizeSelector
                        shippingAndDetails
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 24)
                }
                stickyFooter
            }
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(EditorialTheme.charcoal)
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text(product.collection.title)
                        .font(.system(size: 16, weight: .medium, design: .serif))
                        .tracking(2.5)
                        .foregroundStyle(EditorialTheme.charcoal)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        store.toggleWishlist(product.id)
                    } label: {
                        Image(systemName: store.isWishlisted(product.id) ? "heart.fill" : "heart")
                            .foregroundStyle(EditorialTheme.charcoal)
                    }
                }
            }
            .sheet(isPresented: $showSizeGuide) {
                SizeGuideView(silhouette: product.silhouette, garmentName: product.hebrewTitle)
                    .environment(\.layoutDirection, .rightToLeft)
                    .environment(\.locale, Locale(identifier: "he_IL"))
            }
        }
    }

    private var heroImageName: String {
        if let back = product.backArtworkAssetName, showBackArtwork {
            return back
        }
        return product.imageName(for: selectedColor)
    }

    private var garmentHero: some View {
        EditorialTheme.stoneSurface
            .frame(maxWidth: .infinity)
            .frame(height: 310)
            .overlay {
                Image(heroImageName)
                    .resizable()
                    .scaledToFill()
                    .id(heroImageName)
            }
            .clipped()
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(EditorialTheme.hairline, lineWidth: 1)
            )
            .overlay(alignment: .bottom) {
                if product.isGraphicEdition {
                    sideToggle
                        .padding(.bottom, 10)
                }
            }
            .id(heroImageName)
    }

    private var sideToggle: some View {
        HStack(spacing: 4) {
            sideButton(title: "גב", back: true)
            sideButton(title: "חזית", back: false)
        }
        .padding(4)
        .background(Capsule().fill(EditorialTheme.alabaster.opacity(0.94)))
        .overlay(Capsule().stroke(EditorialTheme.hairline, lineWidth: 1))
    }

    private func sideButton(title: String, back: Bool) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                showBackArtwork = back
            }
        } label: {
            Text(title)
                .font(.system(size: 13, weight: showBackArtwork == back ? .semibold : .regular))
                .foregroundStyle(showBackArtwork == back ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                .padding(.horizontal, 18)
                .padding(.vertical, 6)
                .background(Capsule().fill(showBackArtwork == back ? EditorialTheme.charcoal : Color.clear))
        }
        .buttonStyle(.plain)
    }

    private var titleAndPrice: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("\(product.collection.title) · \(product.gender.label)")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(EditorialTheme.sand)
                Spacer()
                Label("פטור ממכס בישראל", systemImage: "checkmark.seal.fill")
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundStyle(EditorialTheme.sage)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Capsule().fill(EditorialTheme.sageSoft))
            }

            Text(product.hebrewTitle)
                .font(EditorialTheme.editorialTitle(24))
                .foregroundStyle(EditorialTheme.charcoal)

            Text(product.englishName)
                .font(.system(size: 13))
                .foregroundStyle(EditorialTheme.taupe)

            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text("₪\(product.priceNIS)")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(EditorialTheme.charcoal)
                if let original = product.originalPriceNIS, product.isOnWinterSale {
                    Text("₪\(original)")
                        .font(.system(size: 16))
                        .strikethrough()
                        .foregroundStyle(EditorialTheme.taupe)
                    Text("מבצע חורף")
                        .font(.system(size: 11, weight: .medium, design: .serif))
                        .tracking(0.8)
                        .foregroundStyle(EditorialTheme.charcoal)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .overlay(Capsule().stroke(EditorialTheme.sand, lineWidth: 0.8))
                }
                Text("משלוח לישראל: ₪39 · חינם מ־3 פריטים")
                    .font(.system(size: 12))
                    .foregroundStyle(EditorialTheme.taupe)
            }
            .padding(.top, 2)
        }
    }

    private var colorSelector: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("צבע:")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(EditorialTheme.charcoal)
                Text(selectedColor.hebrewName)
                    .font(.system(size: 14))
                    .foregroundStyle(EditorialTheme.taupe)
            }

            HStack(spacing: 12) {
                ForEach(product.colors) { color in
                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            selectedColor = color
                            // Graphic Edition: show the front photo in the chosen color
                            showBackArtwork = false
                        }
                    } label: {
                        ZStack {
                            Circle()
                                .fill(color.swatchColor)
                                .frame(width: 32, height: 32)
                                .overlay(
                                    Circle()
                                        .stroke(EditorialTheme.hairline, lineWidth: 1)
                                )
                            if selectedColor == color {
                                Circle()
                                    .stroke(EditorialTheme.charcoal, lineWidth: 2)
                                    .frame(width: 40, height: 40)
                            }
                        }
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(color.hebrewName)
                }
            }
        }
    }

    private var sizeSelector: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("מידה:")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(EditorialTheme.charcoal)
                Text(selectedSize.rawValue)
                    .font(.system(size: 14))
                    .foregroundStyle(EditorialTheme.taupe)
                Spacer()
                if product.silhouette.isShoe {
                    Text("מידות אירופאיות (EU)")
                        .font(.system(size: 12))
                        .foregroundStyle(EditorialTheme.taupe)
                } else if product.silhouette.isHat {
                    Text("מידה אחידה")
                        .font(.system(size: 12))
                        .foregroundStyle(EditorialTheme.taupe)
                } else {
                Button {
                    showSizeGuide = true
                } label: {
                    Label("טבלת מידות בס״מ", systemImage: "ruler")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(EditorialTheme.charcoal)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(EditorialTheme.sandSoft))
                }
                .buttonStyle(.plain)
                }
            }

            HStack(spacing: 8) {
                ForEach(product.availableSizes) { size in
                    Button {
                        selectedSize = size
                    } label: {
                        Text(size.rawValue)
                            .font(.system(size: 14, weight: selectedSize == size ? .semibold : .regular))
                            .foregroundStyle(selectedSize == size ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 11)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(selectedSize == size ? EditorialTheme.charcoal : EditorialTheme.cardWhite)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .stroke(selectedSize == size ? EditorialTheme.charcoal : EditorialTheme.hairline, lineWidth: 1)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var shippingAndDetails: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 8) {
                Label("זמן אספקה משוער: עד 15 ימים לישראל", systemImage: "shippingbox")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(EditorialTheme.charcoal)
                Text("המשלוח נשלח ישירות עד אליך בישראל. מומלץ לבדוק את טבלת המידות בס״מ לפני ההזמנה.")
                    .font(.system(size: 12))
                    .foregroundStyle(EditorialTheme.taupe)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .editorialCard(cornerRadius: 14)

            VStack(alignment: .leading, spacing: 8) {
                Text("תיאור ובד")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(EditorialTheme.charcoal)
                Text(product.description)
                    .font(.system(size: 14))
                    .foregroundStyle(EditorialTheme.taupe)
                Divider()
                detailRow(title: product.isGraphicEdition ? "סמל ועיצוב" : "סמל ZQ", value: product.embroiderySpec)
                detailRow(title: "הרכב בד", value: product.fabricSummary)
                detailRow(title: "טיפול וכביסה", value: product.careInstructions)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .editorialCard(cornerRadius: 14)
        }
    }

    private func detailRow(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(EditorialTheme.charcoal)
            Text(value)
                .font(.system(size: 13))
                .foregroundStyle(EditorialTheme.taupe)
        }
    }

    private var stickyFooter: some View {
        VStack(spacing: 8) {
            Divider()
            Button {
                let generator = UIImpactFeedbackGenerator(style: .medium)
                generator.impactOccurred()
                store.addToBag(product: product, color: selectedColor, size: selectedSize)
                withAnimation {
                    addedToast = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
                    withAnimation { addedToast = false }
                }
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: addedToast ? "checkmark.circle.fill" : "bag.badge.plus")
                    Text(addedToast ? "נוסף לסל הקניות" : "הוספה לסל · ₪\(product.priceNIS)")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundStyle(EditorialTheme.alabaster)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(addedToast ? EditorialTheme.sage : EditorialTheme.charcoal)
                )
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
        }
        .background(EditorialTheme.alabaster)
    }
}
