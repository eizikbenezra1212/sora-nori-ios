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
            return "קפוצ׳ונים במהדורה מיוחדת: רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד."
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
        case .graphic: return "הדפס DTG"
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

    /// Strict separation: men shows only men's items, women shows only women's items
    func matches(_ filter: GenderFilter) -> Bool {
        switch filter {
        case .all: return true
        case .men: return self == .men
        case .women: return self == .women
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

    var id: String { rawValue }

    var title: String {
        switch self {
        case .tees: return "חולצות טי"
        case .oversize: return "אוברסייז"
        case .cropsAndTanks: return "קרופ וגופיות"
        case .sweatshirts: return "סווטשירטים"
        case .hoodies: return "קפוצ׳ונים"
        case .bottoms: return "מכנסיים"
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

    var isBottom: Bool {
        [.leggings, .joggers, .sweatpants, .cargo, .chino, .shorts, .widePants].contains(self)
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
        }
    }
}

enum GarmentSize: String, CaseIterable, Codable, Identifiable {
    case s = "S"
    case m = "M"
    case l = "L"
    case xl = "XL"
    case xxl = "2XL"

    var id: String { rawValue }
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
    let printfulBlankModel: String
    let printfulProductId: Int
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

    var primaryColor: GarmentColor {
        colors.first ?? .black
    }

    var embroiderySpec: String {
        if isGraphicEdition {
            return "רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד"
        }
        if silhouette.isBottom {
            return "רקמה בולטת (3D Embroidery) עדינה במותן/ירך שמאל — לוגו ZQ ב\(collection.embroideryThread)"
        }
        return "רקמה בולטת (3D Embroidery) קטנה בצד החזה — לוגו ZQ ב\(collection.embroideryThread)"
    }

    /// Front view photo of the garment in the chosen color
    func imageName(for color: GarmentColor) -> String {
        if isGraphicEdition {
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
    var street: String = ""
    var city: String = ""
    var postalCode: String = ""
    var phone: String = ""

    var isValid: Bool {
        !fullName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !street.trimmingCharacters(in: .whitespaces).isEmpty &&
        !city.trimmingCharacters(in: .whitespaces).isEmpty &&
        !phone.trimmingCharacters(in: .whitespaces).isEmpty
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
    let steps: [OrderStatusStep]
    let isPreviewOrder: Bool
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
