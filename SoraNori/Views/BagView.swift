import SwiftUI

struct BagView: View {
    @EnvironmentObject private var store: StoreManager
    @State private var placedOrder: OrderRecord?
    @State private var isProcessingCheckout: Bool = false
    @State private var refreshingOrderId: String? = nil
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""
    @State private var showAlert: Bool = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    if store.cartItems.isEmpty {
                        emptyBagCard
                    } else {
                        customsThresholdCard
                        bagItemsList
                        freeShippingNote
                        shippingFormCard
                        orderSummaryCard
                    }

                    if !store.orders.isEmpty {
                        recentOrdersSection
                    }

                    orderServiceSection
                }
                .padding(16)
                .padding(.bottom, 24)
            }
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .navigationTitle("סל קניות והזמנות")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    AccessibilityHeaderButton()
                }
            }
            .alert(alertTitle, isPresented: $showAlert) {
                Button("הבנתי", role: .cancel) {}
            } message: {
                Text(alertMessage)
            }
            .sheet(item: $placedOrder) { order in
                OrderConfirmationSheet(order: order)
                    .environment(\.layoutDirection, .rightToLeft)
                    .environment(\.locale, Locale(identifier: "he_IL"))
            }
        }
    }

    private func presentAlert(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        showAlert = true
    }

    private func startPayPalCheckout() async {
        guard !isProcessingCheckout else { return }
        if let validationError = store.shippingAddress.validationError {
            presentAlert(title: "נא להשלים פרטי משלוח", message: validationError)
            return
        }

        isProcessingCheckout = true
        defer { isProcessingCheckout = false }

        do {
            let created = try await ZQCheckoutClient.shared.createOrder(
                items: store.cartItems,
                shipping: store.shippingAddress
            )
            guard let approveURL = URL(string: created.approveUrl) else {
                throw ZQCheckoutError.invalidApproveURL
            }

            let authResult = try await ZQCheckoutClient.shared.authenticatePayPal(approveURL: approveURL)
            switch authResult {
            case .cancelled:
                presentAlert(title: "התשלום בוטל", message: "התשלום בוטל — לא בוצע חיוב")
            case .approved(let token):
                let captured = try await ZQCheckoutClient.shared.captureOrder(paypalOrderId: token)
                let order = store.recordConfirmedOrder(
                    orderId: captured.order.orderId,
                    paypalCaptureId: captured.order.paypalCaptureId,
                    totalIls: captured.order.totalIls,
                    shippingIls: captured.order.shippingIls,
                    fulfillmentStatus: captured.order.fulfillmentStatus
                )
                placedOrder = order
            }
        } catch {
            presentAlert(title: "התשלום לא הושלם", message: error.localizedDescription)
        }
    }

    private var emptyBagCard: some View {
        VStack(spacing: 12) {
            Image(systemName: "bag")
                .zqFont(size: 34, weight: .light)
                .zqSecondaryText(EditorialTheme.sand)
            Text("הסל שלך ריק")
                .zqEditorialTitle(20)
                .foregroundStyle(EditorialTheme.charcoal)
            Text("הוסיפו פריטים מקולקציות ZQ Street ו-ZQ Minimal — כל פריט בודד מתחת לרף הפטור ממכס.")
                .zqFont(size: 13)
                .zqSecondaryText()
                .multilineTextAlignment(.center)
            Button {
                store.openCatalog()
            } label: {
                Text("לגלות את הקולקציות")
                    .zqFont(size: 14, weight: .semibold)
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
                    .zqFont(size: 14, weight: .semibold)
                    .foregroundStyle(store.isCustomsFree ? EditorialTheme.sage : EditorialTheme.amber)
                Spacer()
                Text("₪\(store.bagSubtotalNIS) / ₪\(CatalogData.israelCustomsFreeThresholdNIS)")
                    .zqFont(size: 12, weight: .semibold)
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
            .zqFont(size: 12)
            .zqSecondaryText()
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
                                    .zqFont(size: 11, weight: .semibold, design: .serif)
                                    .tracking(1.2)
                                    .zqSecondaryText(EditorialTheme.sand)
                                Spacer()
                                Button {
                                    store.removeItem(item.id)
                                } label: {
                                    Image(systemName: "trash")
                                        .zqFont(size: 13)
                                        .zqSecondaryText()
                                }
                                .accessibilityLabel("הסרת \(product.hebrewTitle) מהסל")
                            }

                            Text(product.hebrewTitle)
                                .zqFont(size: 14, weight: .semibold)
                                .foregroundStyle(EditorialTheme.charcoal)
                                .lineLimit(1)

                            Text("צבע: \(item.color.hebrewName) · מידה: \(item.size.rawValue)")
                                .zqFont(size: 12)
                                .zqSecondaryText()

                            HStack {
                                Text("₪\(product.priceNIS * item.quantity)")
                                    .zqFont(size: 15, weight: .bold)
                                    .foregroundStyle(EditorialTheme.charcoal)
                                Spacer()
                                HStack(spacing: 12) {
                                    Button {
                                        store.updateQuantity(for: item.id, delta: -1)
                                    } label: {
                                        Image(systemName: "minus")
                                            .zqFont(size: 12, weight: .semibold)
                                            .frame(width: 26, height: 26)
                                            .background(Circle().fill(EditorialTheme.stoneSurface))
                                    }
                                    .accessibilityLabel("הפחתת כמות של \(product.hebrewTitle)")
                                    Text("\(item.quantity)")
                                        .accessibilityLabel("כמות: \(item.quantity)")
                                        .zqFont(size: 14, weight: .semibold)
                                    Button {
                                        store.updateQuantity(for: item.id, delta: 1)
                                    } label: {
                                        Image(systemName: "plus")
                                            .zqFont(size: 12, weight: .semibold)
                                            .frame(width: 26, height: 26)
                                            .background(Circle().fill(EditorialTheme.stoneSurface))
                                    }
                                    .accessibilityLabel("הוספת כמות של \(product.hebrewTitle)")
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

    private var freeShippingNote: some View {
        let isFree = store.isFreeShipping
        let text: String = {
            if isFree {
                return "משלוח חינם לישראל (3+ פריטים)"
            }
            if store.itemsUntilFreeShipping == 1 {
                return "הוסיפו עוד פריט אחד למשלוח חינם"
            }
            return "הוסיפו עוד \(store.itemsUntilFreeShipping) פריטים למשלוח חינם"
        }()
        return HStack(spacing: 10) {
            Image(systemName: isFree ? "checkmark.seal.fill" : "shippingbox")
                .foregroundStyle(isFree ? EditorialTheme.sage : EditorialTheme.charcoal)
            Text(text)
                .zqFont(size: 14, weight: .semibold)
                .foregroundStyle(isFree ? EditorialTheme.sage : EditorialTheme.charcoal)
            Spacer()
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(isFree ? EditorialTheme.sageSoft : EditorialTheme.stoneSurface)
        )
    }

    private var shippingFormCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("כתובת למשלוח בישראל")
                .zqFont(size: 15, weight: .semibold)
                .foregroundStyle(EditorialTheme.charcoal)

            addressField("שם מלא", text: $store.shippingAddress.fullName)
            addressField("אימייל לקבלת אישור הזמנה", text: $store.shippingAddress.email, keyboard: .emailAddress, autocap: false)
            addressField("טלפון לתיאום משלוח", text: $store.shippingAddress.phone, keyboard: .phonePad)
            addressField("רחוב ומספר בית", text: $store.shippingAddress.street)
            HStack(spacing: 10) {
                addressField("עיר", text: $store.shippingAddress.city)
                addressField("מיקוד", text: $store.shippingAddress.postalCode, keyboard: .numberPad)
            }
            addressField("הערות לשליח (אופציונלי)", text: $store.shippingAddress.notes)
        }
        .padding(14)
        .editorialCard(cornerRadius: 14)
    }

    private func addressField(
        _ placeholder: String,
        text: Binding<String>,
        keyboard: UIKeyboardType = .default,
        autocap: Bool = true
    ) -> some View {
        TextField(placeholder, text: text)
            .keyboardType(keyboard)
            .textInputAutocapitalization(autocap ? .sentences : .never)
            .autocorrectionDisabled(!autocap)
            .accessibilityLabel(placeholder)
            .zqFont(size: 14)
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
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("סה״כ מוצרים")
                    .zqFont(size: 14)
                    .zqSecondaryText()
                Spacer()
                Text("₪\(store.bagSubtotalNIS)")
                    .zqFont(size: 15, weight: .semibold)
                    .foregroundStyle(EditorialTheme.charcoal)
            }

            HStack {
                Text("משלוח לישראל")
                    .zqFont(size: 14)
                    .zqSecondaryText()
                Spacer()
                Text(store.shippingNIS == 0 ? "חינם" : "₪\(store.shippingNIS)")
                    .zqFont(size: 15, weight: .semibold)
                    .foregroundStyle(store.shippingNIS == 0 ? EditorialTheme.sage : EditorialTheme.charcoal)
            }

            Divider()

            HStack {
                Text("סה״כ לתשלום")
                    .zqFont(size: 15, weight: .bold)
                    .foregroundStyle(EditorialTheme.charcoal)
                Spacer()
                Text("₪\(store.grandTotalNIS)")
                    .zqFont(size: 17, weight: .bold)
                    .foregroundStyle(EditorialTheme.charcoal)
            }

            CancellationReturnsNotice()
                .padding(.top, 4)

            HStack {
                Text("זמן אספקה משוער")
                    .zqFont(size: 13)
                    .zqSecondaryText()
                Spacer()
                Text("זמן אספקה עד 15 ימים")
                    .zqFont(size: 13, weight: .medium)
                    .foregroundStyle(EditorialTheme.charcoal)
            }

            Button {
                Task { await startPayPalCheckout() }
            } label: {
                HStack(spacing: 8) {
                    if isProcessingCheckout {
                        ProgressView()
                            .tint(EditorialTheme.alabaster)
                    } else {
                        Image(systemName: "lock.fill")
                            .zqFont(size: 13, weight: .semibold)
                    }
                    Text(
                        isProcessingCheckout
                        ? "מתחבר ל־PayPal..."
                        : "לתשלום מאובטח ב־PayPal / אשראי · ₪\(store.grandTotalNIS)"
                    )
                    .zqFont(size: 15, weight: .semibold)
                }
                .foregroundStyle(EditorialTheme.alabaster)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(EditorialTheme.charcoal.opacity(isProcessingCheckout ? 0.7 : 1))
                )
            }
            .disabled(isProcessingCheckout)
            .padding(.top, 4)
            .accessibilityLabel("לתשלום מאובטח, סך הכל \(store.grandTotalNIS) שקלים")
            .accessibilityHint("פותח את עמוד התשלום המאובטח")

            Text("בלחיצה על התשלום אני מאשר/ת את התקנון ותנאי השימוש ואת מדיניות ביטול העסקה.")
                .zqFont(size: 11)
                .zqSecondaryText()
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 14) {
                NavigationLink {
                    LegalDocumentView(document: .terms)
                } label: {
                    Text("תקנון ותנאי שימוש")
                        .zqFont(size: 12, weight: .semibold)
                        .underline()
                        .foregroundStyle(EditorialTheme.charcoal)
                }
                .accessibilityHint("פותח את התקנון ותנאי השימוש")
                NavigationLink {
                    LegalDocumentView(document: .cancellation)
                } label: {
                    Text("ביטול עסקה")
                        .zqFont(size: 12, weight: .semibold)
                        .underline()
                        .foregroundStyle(EditorialTheme.charcoal)
                }
                .accessibilityHint("פותח את מדיניות ביטול העסקה")
                NavigationLink {
                    ReturnsExchangeView()
                } label: {
                    Text("החזרה והחלפת מידה")
                        .zqFont(size: 12, weight: .semibold)
                        .underline()
                        .foregroundStyle(EditorialTheme.charcoal)
                }
                .accessibilityHint("פותח טופס לבקשת החזרה או החלפת מידה")
                Spacer()
            }

            Text("תשלום מאובטח דרך PayPal (כרטיס אשראי או חשבון PayPal). החיוב מתבצע רק לאחר אישור סופי.")
                .zqFont(size: 11)
                .zqSecondaryText()
        }
        .padding(14)
        .editorialCard(cornerRadius: 14)
    }

    /// Cancellation and returns service, always available in the bag / orders tab
    private var orderServiceSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("ביטול, החזרות והחלפות")
                .zqEditorialTitle(19)
                .foregroundStyle(EditorialTheme.charcoal)
                .accessibilityAddTraits(.isHeader)

            CancellationReturnsNotice()

            HStack(spacing: 10) {
                NavigationLink {
                    LegalDocumentView(document: .cancellation)
                } label: {
                    serviceButton(title: "ביטול עסקה", icon: "arrow.uturn.backward.circle")
                }
                .accessibilityHint("פותח את מדיניות ביטול העסקה")
                NavigationLink {
                    ReturnsExchangeView()
                } label: {
                    serviceButton(title: "החזרה והחלפת מידה", icon: "arrow.triangle.2.circlepath")
                }
                .accessibilityHint("פותח טופס לבקשת החזרה או החלפת מידה")
            }
        }
    }

    private func serviceButton(title: String, icon: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .zqFont(size: 13, weight: .semibold)
                .accessibilityHidden(true)
            Text(title)
                .zqFont(size: 13, weight: .semibold)
                .multilineTextAlignment(.center)
        }
        .foregroundStyle(EditorialTheme.charcoal)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .padding(.horizontal, 6)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(EditorialTheme.charcoal, lineWidth: 1.5)
        )
        .contentShape(Rectangle())
    }

    private var recentOrdersSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("הזמנות אחרונות ומעקב")
                .zqEditorialTitle(19)
                .foregroundStyle(EditorialTheme.charcoal)

            ForEach(store.orders) { order in
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("הזמנה \(order.orderNumber)")
                                .zqFont(size: 15, weight: .semibold)
                                .foregroundStyle(EditorialTheme.charcoal)
                            Text(order.statusBadgeText)
                                .zqFont(size: 12, weight: .medium)
                                .foregroundStyle(EditorialTheme.sage)
                        }
                        Spacer()
                        Text("₪\(order.totalNIS)")
                            .zqFont(size: 15, weight: .bold)
                            .foregroundStyle(EditorialTheme.charcoal)
                    }

                    ForEach(order.lines) { line in
                        Text("• \(line.collectionTitle) · \(line.hebrewTitle) (\(line.colorName), \(line.size.rawValue)) ×\(line.quantity)")
                            .zqFont(size: 12)
                            .zqSecondaryText()
                    }

                    if let tracking = order.trackingNumber, !tracking.isEmpty {
                        HStack(spacing: 8) {
                            Image(systemName: "shippingbox.fill")
                                .zqFont(size: 12)
                                .foregroundStyle(EditorialTheme.sage)
                            Text("מספר מעקב: \(tracking)")
                                .zqFont(size: 12, weight: .semibold)
                                .foregroundStyle(EditorialTheme.charcoal)
                            Spacer()
                            if let urlStr = order.trackingUrl, let url = URL(string: urlStr) {
                                Link("מעקב חבילה", destination: url)
                                    .zqFont(size: 12, weight: .semibold)
                                    .foregroundStyle(EditorialTheme.charcoal)
                            }
                        }
                        .padding(8)
                        .background(
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .fill(EditorialTheme.sageSoft)
                        )
                    }

                    Divider()

                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(order.steps) { step in
                            HStack(alignment: .top, spacing: 10) {
                                Image(systemName: step.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .zqFont(size: 14)
                                    .foregroundStyle(step.isCompleted ? EditorialTheme.sage : EditorialTheme.hairline)
                                VStack(alignment: .leading, spacing: 1) {
                                    Text(step.title)
                                        .zqFont(size: 13, weight: .medium)
                                        .foregroundStyle(EditorialTheme.charcoal)
                                    Text(step.subtitle)
                                        .zqFont(size: 11)
                                        .zqSecondaryText()
                                }
                            }
                        }
                    }

                    Button {
                        Task {
                            refreshingOrderId = order.orderNumber
                            defer { refreshingOrderId = nil }
                            do {
                                try await store.refreshOrderStatus(for: order.orderNumber)
                            } catch {
                                presentAlert(title: "עדכון סטטוס", message: "לא ניתן לרענן את סטטוס ההזמנה כרגע.")
                            }
                        }
                    } label: {
                        HStack(spacing: 6) {
                            if refreshingOrderId == order.orderNumber {
                                ProgressView()
                                    .scaleEffect(0.75)
                            } else {
                                Image(systemName: "arrow.clockwise")
                                    .zqFont(size: 12, weight: .semibold)
                            }
                            Text("רענן סטטוס הזמנה")
                                .zqFont(size: 12, weight: .semibold)
                        }
                        .foregroundStyle(EditorialTheme.charcoal)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(
                            Capsule().fill(EditorialTheme.stoneSurface)
                        )
                    }
                    .disabled(refreshingOrderId == order.orderNumber)

                    HStack(spacing: 14) {
                        NavigationLink {
                            LegalDocumentView(document: .cancellation)
                        } label: {
                            Text("ביטול עסקה")
                                .zqFont(size: 12, weight: .semibold)
                                .underline()
                                .foregroundStyle(EditorialTheme.charcoal)
                        }
                        .accessibilityHint("פותח את מדיניות ביטול העסקה")
                        NavigationLink {
                            ReturnsExchangeView(prefillOrderNumber: order.orderNumber)
                        } label: {
                            Text("החזרה והחלפת מידה")
                                .zqFont(size: 12, weight: .semibold)
                                .underline()
                                .foregroundStyle(EditorialTheme.charcoal)
                        }
                        .accessibilityHint("פותח טופס לבקשת החזרה או החלפת מידה להזמנה \(order.orderNumber)")
                        Spacer()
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
                    .zqFont(size: 56)
                    .foregroundStyle(EditorialTheme.sage)
                Text("התשלום התקבל וההזמנה אושרה!")
                    .zqEditorialTitle(24)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .multilineTextAlignment(.center)
                Text("מספר הזמנה \(order.orderNumber) · סה״כ ₪\(order.totalNIS)")
                    .zqFont(size: 15, weight: .medium)
                    .zqSecondaryText()
                Text("שולם · המשלוח בהכנה")
                    .zqFont(size: 13, weight: .semibold)
                    .foregroundStyle(EditorialTheme.sage)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(EditorialTheme.sageSoft))
                Text("נשלח אל: \(order.address.fullName), \(order.address.street), \(order.address.city)")
                    .zqFont(size: 13)
                    .zqSecondaryText()
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Text("חזרה לסל ולמעקב")
                        .zqFont(size: 15, weight: .semibold)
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
