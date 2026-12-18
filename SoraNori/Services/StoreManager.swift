import Foundation
import SwiftUI

@MainActor
final class StoreManager: ObservableObject {
    @Published var wishlistIds: Set<String> = []
    @Published var cartItems: [CartItem] = []
    @Published var orders: [OrderRecord] = []
    @Published var shippingAddress: ShippingAddress = ShippingAddress()
    @Published var selectedTab: Int = 0
    @Published var catalogCollectionFilter: BrandCollection? = nil
    @Published var catalogGenderFilter: GenderFilter = .all
    /// Category preselected for automated screenshots (nil in normal use)
    var screenshotCategory: GarmentCategory? = nil

    private let wishlistKey = "zq_wishlist_v1"
    private let cartKey = "zq_cart_v1"
    private let ordersKey = "zq_orders_v1"
    private let addressKey = "zq_address_v1"

    init() {
        load()
    }

    var totalBagQuantity: Int {
        cartItems.reduce(0) { $0 + $1.quantity }
    }

    var bagSubtotalNIS: Int {
        cartItems.reduce(0) { sum, item in
            let price = CatalogData.product(byId: item.productId)?.priceNIS ?? 0
            return sum + (price * item.quantity)
        }
    }

    var isCustomsFree: Bool {
        bagSubtotalNIS <= CatalogData.israelCustomsFreeThresholdNIS
    }

    var remainingToCustomsThresholdNIS: Int {
        max(0, CatalogData.israelCustomsFreeThresholdNIS - bagSubtotalNIS)
    }

    var wishlistProducts: [Product] {
        CatalogData.products.filter { wishlistIds.contains($0.id) }
    }

    func isWishlisted(_ productId: String) -> Bool {
        wishlistIds.contains(productId)
    }

    func toggleWishlist(_ productId: String) {
        if wishlistIds.contains(productId) {
            wishlistIds.remove(productId)
        } else {
            wishlistIds.insert(productId)
        }
        save()
    }

    func addToBag(product: Product, color: GarmentColor, size: GarmentSize) {
        if let idx = cartItems.firstIndex(where: {
            $0.productId == product.id && $0.color == color && $0.size == size
        }) {
            cartItems[idx].quantity += 1
        } else {
            cartItems.append(CartItem(productId: product.id, color: color, size: size, quantity: 1))
        }
        save()
    }

    func updateQuantity(for itemId: UUID, delta: Int) {
        guard let idx = cartItems.firstIndex(where: { $0.id == itemId }) else { return }
        let updated = cartItems[idx].quantity + delta
        if updated <= 0 {
            cartItems.remove(at: idx)
        } else {
            cartItems[idx].quantity = min(10, updated)
        }
        save()
    }

    func removeItem(_ itemId: UUID) {
        cartItems.removeAll { $0.id == itemId }
        save()
    }

    func placePreviewOrder() -> OrderRecord? {
        guard !cartItems.isEmpty, shippingAddress.isValid else { return nil }
        let snapshots: [OrderLineSnapshot] = cartItems.compactMap { item in
            guard let product = CatalogData.product(byId: item.productId) else { return nil }
            return OrderLineSnapshot(
                id: UUID(),
                hebrewTitle: product.hebrewTitle,
                collectionTitle: product.collection.title,
                colorName: item.color.hebrewName,
                size: item.size,
                quantity: item.quantity,
                unitPriceNIS: product.priceNIS
            )
        }
        let code = "ZQ-\(Int.random(in: 1040...9890))"
        let order = OrderRecord(
            id: UUID(),
            orderNumber: code,
            createdAt: Date(),
            totalNIS: bagSubtotalNIS,
            isCustomsFree: isCustomsFree,
            address: shippingAddress,
            lines: snapshots,
            steps: [
                OrderStatusStep(title: "ההזמנה התקבלה (תצוגת בדיקה)", subtitle: "הזמנת TestFlight מקומית ללא חיוב אשראי", isCompleted: true),
                OrderStatusStep(title: "הכנה וייצור", subtitle: "2–5 ימי עסקים ייצור ובקרת איכות", isCompleted: false),
                OrderStatusStep(title: "משלוח בינלאומי לישראל", subtitle: "5–8 ימי עסקים עד נקודת איסוף / שליח", isCompleted: false),
                OrderStatusStep(title: "נמסר ללקוח", subtitle: "מעקב מלא באפליקציה", isCompleted: false)
            ],
            isPreviewOrder: true
        )
        orders.insert(order, at: 0)
        cartItems.removeAll()
        save()
        return order
    }

    func openCatalog(collection: BrandCollection? = nil, gender: GenderFilter = .all) {
        catalogCollectionFilter = collection
        catalogGenderFilter = gender
        selectedTab = 1
    }

    #if DEBUG
    func seedForScreenshotBag() {
        if cartItems.isEmpty {
            cartItems = [
                CartItem(productId: "street-boxy-heavy-tee", color: .olive, size: .l, quantity: 1)
            ]
        }
        if shippingAddress.fullName.isEmpty {
            shippingAddress = ShippingAddress(
                fullName: "דניאל כהן",
                street: "רחוב דיזנגוף 102",
                city: "תל אביב",
                postalCode: "6433222",
                phone: "050-0000000"
            )
        }
        if orders.isEmpty {
            orders = [
                OrderRecord(
                    id: UUID(),
                    orderNumber: "ZQ-4821",
                    createdAt: Date().addingTimeInterval(-86400 * 2),
                    totalNIS: 229,
                    isCustomsFree: true,
                    address: shippingAddress,
                    lines: [
                        OrderLineSnapshot(
                            id: UUID(),
                            hebrewTitle: "קפוצ׳ון רחוב קלאסי",
                            collectionTitle: "ZQ Street",
                            colorName: "שחור",
                            size: .l,
                            quantity: 1,
                            unitPriceNIS: 229
                        )
                    ],
                    steps: [
                        OrderStatusStep(title: "ההזמנה התקבלה", subtitle: "הועברה לייצור", isCompleted: true),
                        OrderStatusStep(title: "ייצור והדפסה", subtitle: "בתהליך בקרת איכות", isCompleted: true),
                        OrderStatusStep(title: "בדרך לישראל", subtitle: "צפי הגעה 5–8 ימי עסקים", isCompleted: false)
                    ],
                    isPreviewOrder: true
                )
            ]
        }
        wishlistIds.insert("minimal-soft-cotton-tee")
        wishlistIds.insert("street-atelier-heavy-hoodie")
    }
    #endif

    private func save() {
        let enc = JSONEncoder()
        if let d = try? enc.encode(Array(wishlistIds)) { UserDefaults.standard.set(d, forKey: wishlistKey) }
        if let d = try? enc.encode(cartItems) { UserDefaults.standard.set(d, forKey: cartKey) }
        if let d = try? enc.encode(orders) { UserDefaults.standard.set(d, forKey: ordersKey) }
        if let d = try? enc.encode(shippingAddress) { UserDefaults.standard.set(d, forKey: addressKey) }
    }

    private func load() {
        let dec = JSONDecoder()
        if let d = UserDefaults.standard.data(forKey: wishlistKey),
           let arr = try? dec.decode([String].self, from: d) {
            wishlistIds = Set(arr)
        }
        if let d = UserDefaults.standard.data(forKey: cartKey),
           let arr = try? dec.decode([CartItem].self, from: d) {
            cartItems = arr
        }
        if let d = UserDefaults.standard.data(forKey: ordersKey),
           let arr = try? dec.decode([OrderRecord].self, from: d) {
            orders = arr
        }
        if let d = UserDefaults.standard.data(forKey: addressKey),
           let addr = try? dec.decode(ShippingAddress.self, from: d) {
            shippingAddress = addr
        }
    }
}
