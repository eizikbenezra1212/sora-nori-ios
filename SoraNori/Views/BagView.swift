import SwiftUI

struct BagView: View {
    @EnvironmentObject private var store: StoreManager
    @State private var placedOrder: OrderRecord?
    @State private var showValidationAlert: Bool = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    if store.cartItems.isEmpty {
                        emptyBagCard
                    } else {
                        customsThresholdCard
                        bagItemsList
                        shippingFormCard
                        orderSummaryCard
                    }

                    if !store.orders.isEmpty {
                        recentOrdersSection
                    }
                }
                .padding(16)
                .padding(.bottom, 24)
            }
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .navigationTitle("סל קניות והזמנות")
            .navigationBarTitleDisplayMode(.inline)
            .alert("נא להשלים כתובת למשלוח", isPresented: $showValidationAlert) {
                Button("הבנתי", role: .cancel) {}
            } message: {
                Text("מלאו שם מלא, רחוב ומספר, עיר וטלפון כדי להשלים את הזמנת התצוגה.")
            }
            .sheet(item: $placedOrder) { order in
                OrderConfirmationSheet(order: order)
                    .environment(\.layoutDirection, .rightToLeft)
                    .environment(\.locale, Locale(identifier: "he_IL"))
            }
        }
    }

    private var emptyBagCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "bag")
                .font(.system(size: 34, weight: .light))
                .foregroundStyle(EditorialTheme.sand)
            Text("הסל שלך ריק")
                .font(EditorialTheme.editorialTitle(20))
                .foregroundStyle(EditorialTheme.charcoal)
            Text("הוסיפו פריטים מקולקציות ZQ Street ו-ZQ Minimal — כל פריט בודד מתחת לרף הפטור ממכס.")
                .font(.system(size: 13))
                .foregroundStyle(EditorialTheme.taupe)
                .multilineTextAlignment(.center)
            Button {
                store.openCatalog()
            } label: {
                Text("לגלות את הקולקציות")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(EditorialTheme.alabaster)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 11)
                    .background(Capsule().fill(EditorialTheme.charcoal))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 32)
        .padding(.horizontal, 20)
        .editorialCard(cornerRadius: 16)
    }

    private var customsThresholdCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: store.isCustomsFree ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                    .foregroundStyle(store.isCustomsFree ? EditorialTheme.sage : EditorialTheme.amber)
                Text(store.isCustomsFree ? "הזמנה זו פטורה ממכס ומע״מ!" : "מעל רף הפטור ממכס (₪249)")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(store.isCustomsFree ? EditorialTheme.sage : EditorialTheme.amber)
                Spacer()
                Text("₪\(store.bagSubtotalNIS) / ₪\(CatalogData.israelCustomsFreeThresholdNIS)")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(EditorialTheme.charcoal)
            }

            GeometryReader { geo in
                let progress = min(1.0, Double(store.bagSubtotalNIS) / Double(CatalogData.israelCustomsFreeThresholdNIS))
                ZStack(alignment: .leading) {
                    Capsule().fill(EditorialTheme.hairline).frame(height: 6)
                    Capsule()
                        .fill(store.isCustomsFree ? EditorialTheme.sage : EditorialTheme.amber)
                        .frame(width: max(8, geo.size.width * progress), height: 6)
                }
            }
            .frame(height: 6)

            Text(
                store.isCustomsFree
                ? "נותרו ₪\(store.remainingToCustomsThresholdNIS) עד רף $75. משלוח לישראל ללא תשלום מע״מ נוסף."
                : "מעל ₪249 ($75) חל מע״מ 18% בכניסה לישראל. ניתן לפצל ל-2 הזמנות נפרדות כדי לשמור על פטור."
            )
            .font(.system(size: 12))
            .foregroundStyle(EditorialTheme.taupe)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(store.isCustomsFree ? EditorialTheme.sageSoft : EditorialTheme.amberSoft)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(store.isCustomsFree ? EditorialTheme.sage.opacity(0.25) : EditorialTheme.amber.opacity(0.3), lineWidth: 1)
        )
    }

    private var bagItemsList: some View {
        VStack(spacing: 12) {
            ForEach(store.cartItems) { item in
                if let product = CatalogData.product(byId: item.productId) {
                    HStack(spacing: 12) {
                        Image(product.backArtworkAssetName ?? product.imageName(for: item.color))
                            .resizable()
                            .aspectRatio(4 / 5, contentMode: .fill)
                            .frame(width: 72, height: 90)
                            .clipped()
                            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(product.collection.title)
                                    .font(.system(size: 11, weight: .semibold, design: .serif))
                                    .tracking(1.2)
                                    .foregroundStyle(EditorialTheme.sand)
                                Spacer()
                                Button {
                                    store.removeItem(item.id)
                                } label: {
                                    Image(systemName: "trash")
                                        .font(.system(size: 13))
                                        .foregroundStyle(EditorialTheme.taupe)
                                }
                            }

                            Text(product.hebrewTitle)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(EditorialTheme.charcoal)
                                .lineLimit(1)

                            Text("צבע: \(item.color.hebrewName) · מידה: \(item.size.rawValue)")
                                .font(.system(size: 12))
                                .foregroundStyle(EditorialTheme.taupe)

                            HStack {
                                Text("₪\(product.priceNIS * item.quantity)")
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundStyle(EditorialTheme.charcoal)
                                Spacer()
                                HStack(spacing: 12) {
                                    Button {
                                        store.updateQuantity(for: item.id, delta: -1)
                                    } label: {
                                        Image(systemName: "minus")
                                            .font(.system(size: 12, weight: .semibold))
                                            .frame(width: 26, height: 26)
                                            .background(Circle().fill(EditorialTheme.stoneSurface))
                                    }
                                    Text("\(item.quantity)")
                                        .font(.system(size: 14, weight: .semibold))
                                    Button {
                                        store.updateQuantity(for: item.id, delta: 1)
                                    } label: {
                                        Image(systemName: "plus")
                                            .font(.system(size: 12, weight: .semibold))
                                            .frame(width: 26, height: 26)
                                            .background(Circle().fill(EditorialTheme.stoneSurface))
                                    }
                                }
                                .foregroundStyle(EditorialTheme.charcoal)
                            }
                            .padding(.top, 2)
                        }
                    }
                    .padding(12)
                    .editorialCard(cornerRadius: 14)
                }
            }
        }
    }

    private var shippingFormCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("כתובת למשלוח בישראל")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(EditorialTheme.charcoal)

            addressField("שם מלא", text: $store.shippingAddress.fullName)
            addressField("רחוב ומספר בית", text: $store.shippingAddress.street)
            HStack(spacing: 10) {
                addressField("עיר", text: $store.shippingAddress.city)
                addressField("מיקוד", text: $store.shippingAddress.postalCode)
            }
            addressField("טלפון לתיאום משלוח", text: $store.shippingAddress.phone)
        }
        .padding(14)
        .editorialCard(cornerRadius: 14)
    }

    private func addressField(_ placeholder: String, text: Binding<String>) -> some View {
        TextField(placeholder, text: text)
            .font(.system(size: 14))
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(EditorialTheme.alabaster)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .stroke(EditorialTheme.hairline, lineWidth: 1)
            )
    }

    private var orderSummaryCard: some View {
        let quote = PrintfulClient.shared.israelStandardQuote(itemCount: store.totalBagQuantity)
        return VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("סה״כ מוצרים (כולל משלוח)")
                    .font(.system(size: 14))
                    .foregroundStyle(EditorialTheme.taupe)
                Spacer()
                Text("₪\(store.bagSubtotalNIS)")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(EditorialTheme.charcoal)
            }

            HStack {
                Text("זמן אספקה משוער")
                    .font(.system(size: 13))
                    .foregroundStyle(EditorialTheme.taupe)
                Spacer()
                Text("\(quote.minDeliveryDays)–\(quote.maxDeliveryDays) ימי עסקים לישראל")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(EditorialTheme.charcoal)
            }

            Button {
                if let order = store.placePreviewOrder() {
                    placedOrder = order
                } else {
                    showValidationAlert = true
                }
            } label: {
                Text("יצירת הזמנת בדיקה (TestFlight) · ₪\(store.bagSubtotalNIS)")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(EditorialTheme.alabaster)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(EditorialTheme.charcoal)
                    )
            }
            .padding(.top, 4)

            Text("מצב תצוגת TestFlight — ההזמנה נשמרת מקומית למעקב מלא ללא חיוב כרטיס אשראי.")
                .font(.system(size: 11))
                .foregroundStyle(EditorialTheme.taupe)
        }
        .padding(14)
        .editorialCard(cornerRadius: 14)
    }

    private var recentOrdersSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("הזמנות אחרונות ומעקב")
                .font(EditorialTheme.editorialTitle(19))
                .foregroundStyle(EditorialTheme.charcoal)

            ForEach(store.orders) { order in
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("הזמנה \(order.orderNumber)")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(EditorialTheme.charcoal)
                        Spacer()
                        Text("₪\(order.totalNIS)")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundStyle(EditorialTheme.charcoal)
                    }

                    ForEach(order.lines) { line in
                        Text("• \(line.collectionTitle) · \(line.hebrewTitle) (\(line.colorName), \(line.size.rawValue)) ×\(line.quantity)")
                            .font(.system(size: 12))
                            .foregroundStyle(EditorialTheme.taupe)
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(order.steps) { step in
                            HStack(alignment: .top, spacing: 10) {
                                Image(systemName: step.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .font(.system(size: 14))
                                    .foregroundStyle(step.isCompleted ? EditorialTheme.sage : EditorialTheme.hairline)
                                VStack(alignment: .leading, spacing: 1) {
                                    Text(step.title)
                                        .font(.system(size: 13, weight: .medium))
                                        .foregroundStyle(EditorialTheme.charcoal)
                                    Text(step.subtitle)
                                        .font(.system(size: 11))
                                        .foregroundStyle(EditorialTheme.taupe)
                                }
                            }
                        }
                    }
                }
                .padding(14)
                .editorialCard(cornerRadius: 14)
            }
        }
    }
}

struct OrderConfirmationSheet: View {
    @Environment(\.dismiss) private var dismiss
    let order: OrderRecord

    var body: some View {
        NavigationStack {
            VStack(spacing: 18) {
                Spacer()
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(EditorialTheme.sage)
                Text("הזמנת הבדיקה נוצרה!")
                    .font(EditorialTheme.editorialTitle(24))
                    .foregroundStyle(EditorialTheme.charcoal)
                Text("מספר הזמנה \(order.orderNumber) · סה״כ ₪\(order.totalNIS)")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(EditorialTheme.taupe)
                Text("נשלח אל: \(order.address.fullName), \(order.address.street), \(order.address.city)")
                    .font(.system(size: 13))
                    .foregroundStyle(EditorialTheme.taupe)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Text("חזרה לסל ולמעקב")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(EditorialTheme.alabaster)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(RoundedRectangle(cornerRadius: 12).fill(EditorialTheme.charcoal))
                }
                .padding(16)
            }
            .background(EditorialTheme.alabaster.ignoresSafeArea())
        }
    }
}
