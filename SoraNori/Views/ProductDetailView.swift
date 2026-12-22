import SwiftUI
import UIKit

struct ProductDetailView: View {
    @EnvironmentObject private var store: StoreManager
    @Environment(\.dismiss) private var dismiss
    @Environment(\.zqReduceMotion) private var reduceMotion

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
                            .zqFont(size: 14, weight: .semibold)
                            .foregroundStyle(EditorialTheme.charcoal)
                    }
                    .accessibilityLabel("סגירה")
                    .accessibilityHint("סוגר את עמוד הפריט")
                }
                ToolbarItem(placement: .principal) {
                    Text(product.collection.title)
                        .zqFont(size: 16, weight: .medium, design: .serif)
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
                    .accessibilityLabel(store.isWishlisted(product.id) ? "הסרה מהמועדפים" : "הוספה למועדפים")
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
                    .accessibilityLabel("תמונת \(product.hebrewTitle), צבע \(selectedColor.hebrewName)")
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
                .zqFont(size: 13, weight: showBackArtwork == back ? .semibold : .regular)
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
                    .zqFont(size: 12, weight: .semibold)
                    .zqSecondaryText(EditorialTheme.sand)
                Spacer()
                Label("פטור ממכס בישראל", systemImage: "checkmark.seal.fill")
                    .zqFont(size: 11, weight: .semibold)
                    .foregroundStyle(EditorialTheme.sage)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Capsule().fill(EditorialTheme.sageSoft))
            }

            Text(product.hebrewTitle)
                .zqEditorialTitle(24)
                .foregroundStyle(EditorialTheme.charcoal)

            Text(product.englishName)
                .zqFont(size: 13)
                .zqSecondaryText()

            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text("₪\(product.priceNIS)")
                    .zqFont(size: 24, weight: .bold)
                    .foregroundStyle(EditorialTheme.charcoal)
                if let original = product.originalPriceNIS, product.isOnWinterSale {
                    Text("₪\(original)")
                        .zqFont(size: 16)
                        .strikethrough()
                        .zqSecondaryText()
                    Text("מבצע חורף")
                        .zqFont(size: 11, weight: .medium, design: .serif)
                        .tracking(0.8)
                        .foregroundStyle(EditorialTheme.charcoal)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .overlay(Capsule().stroke(EditorialTheme.sand, lineWidth: 0.8))
                }
                Text("משלוח לישראל: ₪39 · חינם מ־3 פריטים")
                    .zqFont(size: 12)
                    .zqSecondaryText()
            }
            .padding(.top, 2)
        }
    }

    private var colorSelector: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("צבע:")
                    .zqFont(size: 14, weight: .semibold)
                    .foregroundStyle(EditorialTheme.charcoal)
                Text(selectedColor.hebrewName)
                    .zqFont(size: 14)
                    .zqSecondaryText()
            }

            HStack(spacing: 12) {
                ForEach(product.colors) { color in
                    Button {
                        withAnimation(reduceMotion ? nil : .easeInOut(duration: 0.18)) {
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
                    .accessibilityLabel("צבע \(color.hebrewName)")
                    .accessibilityHint("מציג את הפריט בצבע \(color.hebrewName)")
                    .accessibilityAddTraits(selectedColor == color ? [.isSelected, .isButton] : .isButton)
                }
            }
        }
    }

    private var sizeSelector: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("מידה:")
                    .zqFont(size: 14, weight: .semibold)
                    .foregroundStyle(EditorialTheme.charcoal)
                Text(selectedSize.rawValue)
                    .zqFont(size: 14)
                    .zqSecondaryText()
                Spacer()
                if product.silhouette.isShoe {
                    Text("מידות אירופאיות (EU)")
                        .zqFont(size: 12)
                        .zqSecondaryText()
                } else if product.silhouette.isHat {
                    Text("מידה אחידה")
                        .zqFont(size: 12)
                        .zqSecondaryText()
                } else {
                Button {
                    showSizeGuide = true
                } label: {
                    Label("טבלת מידות בס״מ", systemImage: "ruler")
                        .zqFont(size: 13, weight: .semibold)
                        .foregroundStyle(EditorialTheme.charcoal)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(EditorialTheme.sandSoft))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("טבלת מידות בסנטימטרים")
                .accessibilityHint("פותח את טבלת המידות")
                }
            }

            HStack(spacing: 8) {
                ForEach(product.availableSizes) { size in
                    Button {
                        selectedSize = size
                    } label: {
                        Text(size.rawValue)
                            .zqFont(size: 14, weight: selectedSize == size ? .semibold : .regular)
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
                    .accessibilityLabel("מידה \(size.rawValue)")
                    .accessibilityHint("בוחר מידה \(size.rawValue)")
                    .accessibilityAddTraits(selectedSize == size ? [.isSelected, .isButton] : .isButton)
                }
            }
        }
    }

    private var shippingAndDetails: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 8) {
                Label("זמן אספקה משוער: עד 15 ימים לישראל", systemImage: "shippingbox")
                    .zqFont(size: 13, weight: .semibold)
                    .foregroundStyle(EditorialTheme.charcoal)
                Text("המשלוח נשלח ישירות עד אליך בישראל. מומלץ לבדוק את טבלת המידות בס״מ לפני ההזמנה.")
                    .zqFont(size: 12)
                    .zqSecondaryText()
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .editorialCard(cornerRadius: 14)

            VStack(alignment: .leading, spacing: 8) {
                Text("תיאור ובד")
                    .zqFont(size: 15, weight: .semibold)
                    .foregroundStyle(EditorialTheme.charcoal)
                Text(product.description)
                    .zqFont(size: 14)
                    .zqSecondaryText()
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
                .zqFont(size: 12, weight: .semibold)
                .foregroundStyle(EditorialTheme.charcoal)
            Text(value)
                .zqFont(size: 13)
                .zqSecondaryText()
        }
    }

    private var stickyFooter: some View {
        VStack(spacing: 8) {
            Divider()
            Button {
                let generator = UIImpactFeedbackGenerator(style: .medium)
                generator.impactOccurred()
                store.addToBag(product: product, color: selectedColor, size: selectedSize)
                withAnimation(reduceMotion ? nil : .default) {
                    addedToast = true
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) {
                    withAnimation(reduceMotion ? nil : .default) { addedToast = false }
                }
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: addedToast ? "checkmark.circle.fill" : "bag.badge.plus")
                    Text(addedToast ? "נוסף לסל הקניות" : "הוספה לסל · ₪\(product.priceNIS)")
                        .zqFont(size: 16, weight: .semibold)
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
            .accessibilityLabel("הוספה לסל, \(product.hebrewTitle), צבע \(selectedColor.hebrewName), מידה \(selectedSize.rawValue), מחיר \(product.priceNIS) שקלים")
            .accessibilityHint("מוסיף את הפריט לסל הקניות")
        }
        .background(EditorialTheme.alabaster)
    }
}
