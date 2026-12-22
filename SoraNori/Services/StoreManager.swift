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
    /// Browsing gender — always exactly one of .men / .women (never mixed)
    @Published var catalogGenderFilter: GenderFilter = StoreManager.loadGender() {
        didSet { UserDefaults.standard.set(catalogGenderFilter.rawValue, forKey: StoreManager.genderKey) }
    }
    /// Browsing season — always exactly one of summer / winter
    @Published var catalogSeasonFilter: GarmentSeason = StoreManager.loadSeason() {
        didSet { UserDefaults.standard.set(catalogSeasonFilter.rawValue, forKey: StoreManager.seasonKey) }
    }
    /// Catalog shows only winter-sale items when true
    @Published var catalogSaleOnly: Bool = false
    /// Accessibility settings sheet
    @Published var showAccessibilitySheet: Bool = false
    /// Tracks programmatic navigation to Catalog so manual tab taps clear stale collection filters
    private var isNavigatingViaOpenCatalog: Bool = false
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

    /// Total quantity across all items in the bag
    var totalItemCount: Int {
        totalBagQuantity
    }

    /// Shipping to Israel: ₪39 for 1–2 items, free from 3 items
    static let shippingFeeNIS: Int = 39
    static let freeShippingMinItems: Int = 3

    var shippingNIS: Int {
        if cartItems.isEmpty || totalItemCount >= Self.freeShippingMinItems {
            return 0
        }
        return Self.shippingFeeNIS
    }

    var isFreeShipping: Bool {
        !cartItems.isEmpty && shippingNIS == 0
    }

    var itemsUntilFreeShipping: Int {
        max(0, Self.freeShippingMinItems - totalItemCount)
    }

    var grandTotalNIS: Int {
        bagSubtotalNIS + shippingNIS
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

    func recordConfirmedOrder(
        orderId: String,
        paypalCaptureId: String?,
        totalIls: Int,
        shippingIls: Int? = nil,
        fulfillmentStatus: String?
    ) -> OrderRecord {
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
        let status = fulfillmentStatus ?? "PENDING_FULFILLMENT"
        let order = OrderRecord(
            id: UUID(),
            orderNumber: orderId,
            createdAt: Date(),
            totalNIS: totalIls,
            isCustomsFree: (totalIls - (shippingIls ?? shippingNIS)) <= CatalogData.israelCustomsFreeThresholdNIS,
            address: shippingAddress,
            lines: snapshots,
            shippingNIS: shippingIls,
            steps: OrderRecord.buildSteps(fulfillmentStatus: status, trackingNumber: nil),
            paypalCaptureId: paypalCaptureId,
            paymentStatus: "PAID",
            fulfillmentStatus: status,
            trackingNumber: nil,
            trackingUrl: nil
        )
        orders.insert(order, at: 0)
        cartItems.removeAll()
        save()
        return order
    }

    func refreshOrderStatus(for orderNumber: String) async throws {
        let statusResp = try await ZQCheckoutClient.shared.fetchOrderStatus(orderId: orderNumber)
        guard let idx = orders.firstIndex(where: { $0.orderNumber == orderNumber }) else { return }
        orders[idx].paymentStatus = statusResp.paymentStatus
        orders[idx].fulfillmentStatus = statusResp.fulfillmentStatus
        orders[idx].trackingNumber = statusResp.trackingNumber
        orders[idx].trackingUrl = statusResp.trackingUrl
        orders[idx].steps = OrderRecord.buildSteps(
            fulfillmentStatus: statusResp.fulfillmentStatus,
            trackingNumber: statusResp.trackingNumber
        )
        save()
    }

    func openCatalog(collection: BrandCollection? = nil, gender: GenderFilter? = nil, season: GarmentSeason? = nil, saleOnly: Bool = false) {
        isNavigatingViaOpenCatalog = true
        catalogCollectionFilter = collection
        if let gender, gender != .all {
            catalogGenderFilter = gender
        }
        if let season {
            catalogSeasonFilter = season
        }
        catalogSaleOnly = saleOnly
        selectedTab = 1
    }

    /// Products for the current gender + season selection (strict separation)
    func browseProducts(gender: GenderFilter? = nil, season: GarmentSeason? = nil) -> [Product] {
        let g = gender ?? catalogGenderFilter
        let s = season ?? catalogSeasonFilter
        return CatalogData.products.filter { $0.gender.matches(g) && $0.season == s }
    }

    private static let genderKey = "zq_browse_gender_v1"
    private static let seasonKey = "zq_browse_season_v1"

    private static func loadGender() -> GenderFilter {
        if let raw = UserDefaults.standard.string(forKey: genderKey), raw == GenderFilter.women.rawValue {
            return .women
        }
        return .men
    }

    private static func loadSeason() -> GarmentSeason {
        if let raw = UserDefaults.standard.string(forKey: seasonKey), let s = GarmentSeason(rawValue: raw) {
            return s
        }
        return .winter
    }

    func handleTabSelection(_ newTab: Int) {
        if newTab == 1 && !isNavigatingViaOpenCatalog {
            catalogCollectionFilter = nil
        }
        isNavigatingViaOpenCatalog = false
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
                email: "daniel@example.com",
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
                    steps: OrderRecord.buildSteps(fulfillmentStatus: "IN_PRODUCTION", trackingNumber: nil),
                    paymentStatus: "PAID",
                    fulfillmentStatus: "IN_PRODUCTION"
                )
            ]
        }
        wishlistIds.insert("women-crop-top")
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
            // Rebuild timeline labels so saved orders always use the current tracking copy
            orders = arr.map { saved in
                var order = saved
                order.steps = OrderRecord.buildSteps(
                    fulfillmentStatus: order.fulfillmentStatus,
                    trackingNumber: order.trackingNumber
                )
                return order
            }
        }
        if let d = UserDefaults.standard.data(forKey: addressKey),
           let addr = try? dec.decode(ShippingAddress.self, from: d) {
            shippingAddress = addr
        }
    }
}
