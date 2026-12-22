import Foundation
import SwiftUI

enum BrandCollection: String, CaseIterable, Codable, Identifiable {
    case street
    case minimal
    case graphic

    var id: String { rawValue }

    var title: String {
        switch self {
        case .street: return "ZQ Street"
        case .minimal: return "ZQ Minimal"
        case .graphic: return "ZQ Graphic"
        }
    }

    var hebrewSubtitle: String {
        switch self {
        case .street: return "אופנת רחוב ויומיום"
        case .minimal: return "אלגנטי ומינימליסטי"
        case .graphic: return "12 קפוצ׳ונים"
        }
    }

    var editorialDescription: String {
        switch self {
        case .street:
            return "גזרות רחוב נקיות, בדי כותנה עמידים ונוחות יומיומית לגברים ולנשים."
        case .minimal:
            return "קולקציית קפסולה מינימליסטית בגווני אבן, לבן שבור ושחור — אלגנטיות שקטה."
        case .graphic:
            return "קפוצ׳ונים במהדורה מיוחדת: סמל ZQ קטן בחזה שמאל ואיור אמנותי בגב על פליז כבד."
        }
    }

    var heroImageName: String {
        switch self {
        case .street: return "hero_street"
        case .minimal: return "hero_minimal"
        case .graphic: return "graphic_01_wing"
        }
    }

    /// Raised 3D embroidery thread finish of the small left-chest ZQ logo
    var embroideryThread: String {
        switch self {
        case .street: return "חוט כסוף מטאלי"
        case .minimal: return "חוט טונאלי בגוון הבד"
        case .graphic: return "איור אמנותי"
        }
    }
}

enum GenderFilter: String, CaseIterable, Identifiable {
    case all
    case men
    case women

    var id: String { rawValue }

    var title: String {
        switch self {
        case .all: return "הכל"
        case .men: return "גברים"
        case .women: return "נשים"
        }
    }
}

enum ProductGender: String, Codable {
    case men
    case women
    case unisex

    var label: String {
        switch self {
        case .men: return "גברים"
        case .women: return "נשים"
        case .unisex: return "יוניסקס"
        }
    }

    /// Strict separation: each section shows only its own gender. ".all" is never used for browsing
    /// and is treated as men's, so men's and women's items are never mixed on one screen.
    func matches(_ filter: GenderFilter) -> Bool {
        switch filter {
        case .all, .men: return self == .men
        case .women: return self == .women
        }
    }
}

/// Season of a garment, decided strictly by the garment type (not by when it was added)
enum GarmentSeason: String, CaseIterable, Codable, Identifiable {
    case summer
    case winter

    var id: String { rawValue }

    var title: String {
        switch self {
        case .summer: return "קיץ"
        case .winter: return "חורף"
        }
    }

    var icon: String {
        switch self {
        case .summer: return "sun.max.fill"
        case .winter: return "snowflake"
        }
    }
}

enum GarmentCategory: String, CaseIterable, Codable, Identifiable {
    case tees
    case oversize
    case cropsAndTanks
    case sweatshirts
    case hoodies
    case bottoms
    case dresses
    case jackets
    case shoes
    case accessories

    var id: String { rawValue }

    var title: String {
        switch self {
        case .tees: return "חולצות טי"
        case .oversize: return "אוברסייז"
        case .cropsAndTanks: return "קרופ וגופיות"
        case .sweatshirts: return "סווטשירטים"
        case .hoodies: return "קפוצ׳ונים"
        case .bottoms: return "מכנסיים"
        case .dresses: return "שמלות וחצאיות"
        case .jackets: return "ז׳קטים"
        case .shoes: return "נעליים"
        case .accessories: return "כובעים ואביזרים"
        }
    }
}

enum GarmentSilhouette: String, Codable {
    case tee
    case oversize
    case crewneck
    case hoodie
    case cropTop
    case ribTank
    case croppedHoodie
    case croppedSweatshirt
    case leggings
    case joggers
    case sweatpants
    case cargo
    case chino
    case shorts
    case widePants
    case cropZipHoodie
    case washedCropTee
    case longSleeve
    case bikerShorts
    case longlineBra
    case teeDress
    case bodyconDress
    case skaterSkirt
    case bomber
    case shoeLaceUp
    case shoeAthletic
    case shoeSlipOn
    case windbreaker
    case polo
    case hat
    case slides

    /// Summer: short sleeves, polos, crops, tanks, bras, shorts, dresses, skirts, slides, hats.
    /// Winter: hoodies, sweatshirts, jackets, long sleeves, long pants, leggings, sneakers.
    var season: GarmentSeason {
        switch self {
        case .tee, .oversize, .polo, .cropTop, .ribTank, .washedCropTee, .longlineBra,
             .shorts, .bikerShorts, .teeDress, .bodyconDress, .skaterSkirt, .slides, .hat:
            return .summer
        case .crewneck, .hoodie, .croppedHoodie, .croppedSweatshirt, .cropZipHoodie, .longSleeve,
             .leggings, .joggers, .sweatpants, .cargo, .chino, .widePants, .bomber, .windbreaker,
             .shoeLaceUp, .shoeAthletic, .shoeSlipOn:
            return .winter
        }
    }

    var isShoe: Bool {
        [.shoeLaceUp, .shoeAthletic, .shoeSlipOn, .slides].contains(self)
    }

    var isHat: Bool {
        self == .hat
    }

    var isBottom: Bool {
        [.leggings, .joggers, .sweatpants, .cargo, .chino, .shorts, .widePants, .bikerShorts, .skaterSkirt].contains(self)
    }

    var fitNote: String {
        switch self {
        case .tee: return "גזרה ישרה ומדויקת ליומיום (Regular Fit)"
        case .oversize: return "גזרת כתף נופלת רחבה ומרווחת (Relaxed Oversize)"
        case .crewneck: return "גזרה קלאסית נוחה עם ריב אלסטי בצווארון ובשרוולים"
        case .hoodie: return "גזרה מרווחת עם קפוצ׳ון דו-שכבתי וכיס קדמי"
        case .cropTop: return "גזרת קרופ צמודה ומחמיאה מכותנת ריב גמישה (Fitted Rib Crop)"
        case .ribTank: return "גופיית ריב מחמיאה עם כתפיות רחבות וגזרה צמודה (Fitted Rib Tank)"
        case .croppedHoodie: return "קפוצ׳ון קרופ בגזרה בוקסית מרווחת עם שולי ריב אלסטיים (Boxy Cropped Fit)"
        case .croppedSweatshirt: return "סווטשירט קרופ רך עם כתף נופלת וגזרה מודרנית (Relaxed Cropped Fit)"
        case .leggings: return "טייץ גבוה ומעצב עם חגורת מותן רחבה ואחיזה נוחה (High-Waisted Sculpting Fit)"
        case .joggers: return "מכנסי טרנינג בגזרה נשית מרווחת עם מותן גבוה וגומי בקרסול (Relaxed Tapered Fit)"
        case .sweatpants: return "מכנסי טרנינג כבדים בגזרת אוברסייז מרווחת עם מותן אלסטי ושרוך (Oversized Heavyweight Fit)"
        case .cargo: return "מכנסי קרגו מינימליסטיים בגזרה ישרה עם כיסי צד נקיים (Straight Cargo Fit)"
        case .chino: return "מכנסי צ׳ינו אלגנטיים בגזרה ישרה ומחויטת (Tailored Straight Fit)"
        case .shorts: return "מכנסי שורט מכותנה כבדה באורך ברך עם מותן אלסטי ושרוך (Relaxed Knee-Length Fit)"
        case .widePants: return "מכנסיים רחבים אלגנטיים לנשים עם מותן גבוה וקפל קדמי (High-Waisted Wide-Leg Fit)"
        case .cropZipHoodie: return "קפוצ׳ון קרופ עם רוכסן קדמי מלא וגזרה בוקסית קצרה (Cropped Zip-Up Fit)"
        case .washedCropTee: return "חולצת קרופ שטופה בגזרת אוברסייז בוקסית עם כתף נופלת (Washed Boxy Crop Fit)"
        case .longSleeve: return "חולצת שרוול ארוך מכותנה כבדה בגזרה משוחררת ונקייה (Relaxed Long Sleeve Fit)"
        case .bikerShorts: return "מכנסי בייקר שורט בגזרה גבוהה ומעצבת עד אמצע הירך (High-Waisted Biker Fit)"
        case .longlineBra: return "גוזיית ספורט ארוכה עם תמיכה נוחה ופס תחתון רחב (Longline Support Fit)"
        case .teeDress: return "שמלת טי מכותנה בגזרה משוחררת ואלגנטית עד הברך (Relaxed Tee Dress Fit)"
        case .bodyconDress: return "שמלת מידי צמודה ומחמיאה באורך מידי (Fitted Bodycon Midi Fit)"
        case .skaterSkirt: return "חצאית מיני סקייטר נקייה עם מותן גבוה ונפילה מתרחבת (High-Waisted Skater Fit)"
        case .bomber: return "ז׳קט בומבר קלאסי בגזרה נקייה עם צווארון, חפתים ושוליים בריב (Classic Bomber Fit)"
        case .shoeLaceUp: return "סניקרס לואו-טופ נקיות עם שרוכים וסוליה לבנה (Clean Low-Top Fit)"
        case .shoeAthletic: return "סניקרס ספורט קלילות בפרופיל נמוך (Lightweight Low-Profile Fit)"
        case .shoeSlipOn: return "סניקרס סליפ-און נקיות ללא שרוכים (Clean Slip-On Fit)"
        case .windbreaker: return "ז׳קט רוח קל משקל ודוחה מים בגזרה נקייה (Lightweight Windbreaker Fit)"
        case .polo: return "חולצת פולו פיקה קלאסית בגזרה מחמיאה ונקייה (Classic Polo Fit)"
        case .hat: return "מידה אחידה מתכווננת לנוחות מקסימלית (One Size)"
        case .slides: return "כפכפי סלייד קלילים עם סוליה ארגונומית נוחה (Contoured Slide Fit)"
        }
    }
}

enum GarmentColor: String, CaseIterable, Codable, Identifiable {
    case black
    case offwhite
    case stone
    case olive
    case navy
    case heather
    case washedCharcoal
    case white

    var id: String { rawValue }

    var hebrewName: String {
        switch self {
        case .black: return "שחור"
        case .offwhite: return "לבן שבור"
        case .stone: return "אבן / בז׳"
        case .olive: return "זית"
        case .navy: return "כחול נייבי"
        case .heather: return "אפור מלאנז׳"
        case .washedCharcoal: return "פחם שטוף"
        case .white: return "לבן"
        }
    }

    var swatchColor: Color {
        switch self {
        case .black: return Color(hex: "1B1B1D")
        case .offwhite: return Color(hex: "F1EDE5")
        case .stone: return Color(hex: "CFC4B4")
        case .olive: return Color(hex: "4B5443")
        case .navy: return Color(hex: "1F2A3A")
        case .heather: return Color(hex: "A6A6A8")
        case .washedCharcoal: return Color(hex: "3A3A3C")
        case .white: return Color(hex: "F7F7F5")
        }
    }
}

enum GarmentSize: String, CaseIterable, Codable, Identifiable {
    case xs = "XS"
    case s = "S"
    case m = "M"
    case l = "L"
    case xl = "XL"
    case xxl = "2XL"
    // EU shoe sizes
    case eu36 = "36"
    case eu37 = "37"
    case eu38 = "38"
    case eu39 = "39"
    case eu40 = "40"
    case eu41 = "41"
    case eu42 = "42"
    case eu43 = "43"
    case eu44 = "44"
    case eu45 = "45"
    case eu46 = "46"
    case oneSize = "One Size"

    var id: String { rawValue }

    static let clothingSizes: [GarmentSize] = [.s, .m, .l, .xl, .xxl]
    static let menShoeSizes: [GarmentSize] = [.eu40, .eu41, .eu42, .eu43, .eu44, .eu45, .eu46]
    static let womenShoeSizes: [GarmentSize] = [.eu36, .eu37, .eu38, .eu39, .eu40, .eu41]
}

struct SizeMeasurement: Identifiable, Hashable {
    var id: String { size.rawValue }
    let size: GarmentSize
    let chestCm: String
    let lengthCm: String
    let shoulderCm: String
}

struct Product: Identifiable, Codable, Hashable {
    let id: String
    let collection: BrandCollection
    let gender: ProductGender
    let category: GarmentCategory
    let silhouette: GarmentSilhouette
    let englishName: String
    let hebrewTitle: String
    let garmentBlankModel: String
    let supplierStyleId: Int
    let priceNIS: Int
    let estimatedCostNIS: Int
    let colors: [GarmentColor]
    let fabricSummary: String
    let careInstructions: String
    let description: String
    let isFeatured: Bool
    /// Back-artwork asset for ZQ Graphic Edition hoodies (nil for regular products)
    var backArtworkAssetName: String? = nil
    var isGraphicEdition: Bool { backArtworkAssetName != nil }
    /// Dedicated photo asset (used when the product has its own single photo)
    var imageAssetOverride: String? = nil
    /// Price before the winter sale (shown crossed out). priceNIS is always the price charged.
    var originalPriceNIS: Int? = nil
    /// Optional explicit sizes list (e.g. in-stock sizes or One Size)
    var sizesOverride: [GarmentSize]? = nil
    var isOnWinterSale: Bool { if let o = originalPriceNIS { return o > priceNIS } else { return false } }

    /// Season derived from the actual garment type
    var season: GarmentSeason { silhouette.season }

    /// Sizes offered for this product: EU sizes for shoes, S-2XL for clothing
    var availableSizes: [GarmentSize] {
        if let override = sizesOverride, !override.isEmpty {
            return override
        }
        if silhouette.isHat {
            return [.oneSize]
        }
        if silhouette.isShoe {
            return gender == .women ? GarmentSize.womenShoeSizes : GarmentSize.menShoeSizes
        }
        return GarmentSize.clothingSizes
    }

    var defaultSize: GarmentSize {
        availableSizes.contains(.m) ? .m : availableSizes[availableSizes.count / 2]
    }

    var primaryColor: GarmentColor {
        colors.first ?? .black
    }

    var embroiderySpec: String {
        if isGraphicEdition {
            return "סמל ZQ קטן ומינימליסטי בחזה שמאל + איור אמנותי בגב על פליז כבד"
        }
        if silhouette == .slides {
            return "סמל ZQ קטן ומינימליסטי על רצועת הכפכף"
        }
        if silhouette.isHat {
            return "סמל ZQ קטן ומינימליסטי בחזית הכובע"
        }
        if silhouette.isShoe {
            return "סמל ZQ קטן ומינימליסטי בצד הנעל"
        }
        if silhouette.isBottom {
            return "סמל ZQ קטן ומינימליסטי במותן/ירך שמאל"
        }
        return "סמל ZQ קטן ומינימליסטי בצד שמאל של החזה"
    }

    /// Front view photo of the garment in the chosen color
    func imageName(for color: GarmentColor) -> String {
        if let override = imageAssetOverride {
            return override
        }
        if isGraphicEdition {
            // Women's Graphic Edition uses the women's minimal hoodie front photos
            if gender == .women {
                return "garment_minimal_hoodie_\(color.rawValue)"
            }
            return "garment_street_hoodie_\(color.rawValue)"
        }
        return "garment_\(collection.rawValue)_\(silhouette.rawValue)_\(color.rawValue)"
    }

    /// Image shown on product cards: back artwork for Graphic Edition, front otherwise
    var cardImageName: String {
        backArtworkAssetName ?? imageName(for: primaryColor)
    }
}

struct CartItem: Identifiable, Codable, Hashable {
    let id: UUID
    let productId: String
    let color: GarmentColor
    let size: GarmentSize
    var quantity: Int

    init(id: UUID = UUID(), productId: String, color: GarmentColor, size: GarmentSize, quantity: Int = 1) {
        self.id = id
        self.productId = productId
        self.color = color
        self.size = size
        self.quantity = quantity
    }
}

struct ShippingAddress: Codable, Hashable {
    var fullName: String = ""
    var email: String = ""
    var street: String = ""
    var city: String = ""
    var postalCode: String = ""
    var phone: String = ""
    var notes: String = ""

    init(
        fullName: String = "",
        email: String = "",
        street: String = "",
        city: String = "",
        postalCode: String = "",
        phone: String = "",
        notes: String = ""
    ) {
        self.fullName = fullName
        self.email = email
        self.street = street
        self.city = city
        self.postalCode = postalCode
        self.phone = phone
        self.notes = notes
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        fullName = try c.decodeIfPresent(String.self, forKey: .fullName) ?? ""
        email = try c.decodeIfPresent(String.self, forKey: .email) ?? ""
        street = try c.decodeIfPresent(String.self, forKey: .street) ?? ""
        city = try c.decodeIfPresent(String.self, forKey: .city) ?? ""
        postalCode = try c.decodeIfPresent(String.self, forKey: .postalCode) ?? ""
        phone = try c.decodeIfPresent(String.self, forKey: .phone) ?? ""
        notes = try c.decodeIfPresent(String.self, forKey: .notes) ?? ""
    }

    var validationError: String? {
        if fullName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "נא למלא שם מלא."
        }
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmedEmail.isEmpty || !trimmedEmail.contains("@") || !trimmedEmail.contains(".") {
            return "נא להזין כתובת אימייל תקינה לקבלת אישור הזמנה."
        }
        if phone.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "נא להזין מספר טלפון לתיאום משלוח."
        }
        if street.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "נא להזין רחוב ומספר בית."
        }
        if city.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "נא להזין עיר."
        }
        if postalCode.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "נא להזין מיקוד."
        }
        return nil
    }

    var isValid: Bool {
        validationError == nil
    }
}

struct OrderStatusStep: Identifiable, Codable, Hashable {
    let id: UUID
    let title: String
    let subtitle: String
    let isCompleted: Bool

    init(id: UUID = UUID(), title: String, subtitle: String, isCompleted: Bool) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.isCompleted = isCompleted
    }
}

struct OrderLineSnapshot: Identifiable, Codable, Hashable {
    let id: UUID
    let hebrewTitle: String
    let collectionTitle: String
    let colorName: String
    let size: GarmentSize
    let quantity: Int
    let unitPriceNIS: Int
}

struct OrderRecord: Identifiable, Codable, Hashable {
    let id: UUID
    let orderNumber: String
    let createdAt: Date
    let totalNIS: Int
    let isCustomsFree: Bool
    let address: ShippingAddress
    let lines: [OrderLineSnapshot]
    /// Shipping fee charged on this order (nil for orders saved before shipping fees)
    var shippingNIS: Int?
    var steps: [OrderStatusStep]
    var paypalCaptureId: String?
    var paymentStatus: String?
    var fulfillmentStatus: String?
    var trackingNumber: String?
    var trackingUrl: String?

    init(
        id: UUID = UUID(),
        orderNumber: String,
        createdAt: Date = Date(),
        totalNIS: Int,
        isCustomsFree: Bool,
        address: ShippingAddress,
        lines: [OrderLineSnapshot],
        shippingNIS: Int? = nil,
        steps: [OrderStatusStep],
        paypalCaptureId: String? = nil,
        paymentStatus: String? = "PAID",
        fulfillmentStatus: String? = "PENDING_FULFILLMENT",
        trackingNumber: String? = nil,
        trackingUrl: String? = nil
    ) {
        self.id = id
        self.orderNumber = orderNumber
        self.createdAt = createdAt
        self.totalNIS = totalNIS
        self.isCustomsFree = isCustomsFree
        self.address = address
        self.lines = lines
        self.shippingNIS = shippingNIS
        self.steps = steps
        self.paypalCaptureId = paypalCaptureId
        self.paymentStatus = paymentStatus
        self.fulfillmentStatus = fulfillmentStatus
        self.trackingNumber = trackingNumber
        self.trackingUrl = trackingUrl
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        orderNumber = try c.decode(String.self, forKey: .orderNumber)
        createdAt = try c.decodeIfPresent(Date.self, forKey: .createdAt) ?? Date()
        totalNIS = try c.decode(Int.self, forKey: .totalNIS)
        isCustomsFree = try c.decodeIfPresent(Bool.self, forKey: .isCustomsFree) ?? (totalNIS <= 249)
        address = try c.decode(ShippingAddress.self, forKey: .address)
        lines = try c.decode([OrderLineSnapshot].self, forKey: .lines)
        shippingNIS = try c.decodeIfPresent(Int.self, forKey: .shippingNIS)
        steps = try c.decode([OrderStatusStep].self, forKey: .steps)
        paypalCaptureId = try c.decodeIfPresent(String.self, forKey: .paypalCaptureId)
        paymentStatus = try c.decodeIfPresent(String.self, forKey: .paymentStatus)
        fulfillmentStatus = try c.decodeIfPresent(String.self, forKey: .fulfillmentStatus)
        trackingNumber = try c.decodeIfPresent(String.self, forKey: .trackingNumber)
        trackingUrl = try c.decodeIfPresent(String.self, forKey: .trackingUrl)
    }

    var statusBadgeText: String {
        switch fulfillmentStatus {
        case "IN_PRODUCTION":
            return "שולם · המשלוח בהכנה"
        case "SHIPPED":
            return "יצא למשלוח"
        case "DELIVERED":
            return "נמסר"
        default:
            return "שולם · המשלוח בהכנה"
        }
    }

    static func buildSteps(fulfillmentStatus: String?, trackingNumber: String?) -> [OrderStatusStep] {
        let status = fulfillmentStatus ?? "PENDING_FULFILLMENT"
        let inProductionDone = status == "IN_PRODUCTION" || status == "SHIPPED" || status == "DELIVERED"
        let shippedDone = status == "SHIPPED" || status == "DELIVERED"
        let deliveredDone = status == "DELIVERED"

        let shippingSubtitle: String
        if let trackingNumber, !trackingNumber.isEmpty {
            shippingSubtitle = "מספר מעקב: \(trackingNumber)"
        } else {
            shippingSubtitle = "8–11 ימי עסקים עד נקודת איסוף / שליח"
        }

        return [
            OrderStatusStep(
                title: "ההזמנה התקבלה",
                subtitle: "התשלום אושר וההזמנה נקלטה",
                isCompleted: true
            ),
            OrderStatusStep(
                title: "המשלוח בהכנה",
                subtitle: "מכינים ואורזים את ההזמנה שלך",
                isCompleted: inProductionDone
            ),
            OrderStatusStep(
                title: "יצא למשלוח",
                subtitle: shippingSubtitle,
                isCompleted: shippedDone
            ),
            OrderStatusStep(
                title: "נמסר ללקוח",
                subtitle: "מעקב מלא באפליקציה",
                isCompleted: deliveredDone
            )
        ]
    }
}

enum CatalogSort: String, CaseIterable, Identifiable {
    case featured
    case priceLowToHigh
    case priceHighToLow

    var id: String { rawValue }

    var title: String {
        switch self {
        case .featured: return "מומלץ"
        case .priceLowToHigh: return "מחיר: נמוך לגבוה"
        case .priceHighToLow: return "מחיר: גבוה לנמוך"
        }
    }
}
