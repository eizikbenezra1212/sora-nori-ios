import Foundation

enum CatalogData {
    /// Israel customs & VAT-free threshold ($75 ≈ ₪249)
    static let israelCustomsFreeThresholdNIS: Int = 249

    static let products: [Product] = [
        // 1. Classic Tee (Gildan 5000) — ₪139
        Product(
            id: "street-core-tee",
            collection: .street,
            gender: .men,
            category: .tees,
            silhouette: .tee,
            englishName: "OWN Street Core Tee",
            hebrewTitle: "חולצת טי רחוב קלאסית",
            printfulBlankModel: "Gildan 5000",
            printfulProductId: 438,
            priceNIS: 139,
            estimatedCostNIS: 73,
            colors: [.black, .offwhite, .stone, .olive],
            fabricSummary: "100% כותנה סרוקה במשקל 180 גרם/מ״ר, עמידה בכביסות.",
            careInstructions: "כביסה הפוכה ב-30 מעלות. אין לייבש במייבש בחום גבוה.",
            description: "טי-שירט יומיומית בקו נקי עם לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה. יושבת בצורה מחמיאה ומדויקת לכל שעות היום.",
            isFeatured: true
        ),
        Product(
            id: "minimal-studio-essential-tee",
            collection: .minimal,
            gender: .women,
            category: .tees,
            silhouette: .tee,
            englishName: "OWN Minimal Studio Essential Tee",
            hebrewTitle: "חולצת טי נקייה ליומיום",
            printfulBlankModel: "Gildan 5000",
            printfulProductId: 438,
            priceNIS: 139,
            estimatedCostNIS: 73,
            colors: [.offwhite, .stone, .black, .navy],
            fabricSummary: "100% כותנה איכותית 180 גרם/מ״ר, מגע יציב ונעים.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "בסיס מלתחה נקי בקולקציית OWN Minimal עם לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה — משתלבת בקלות עם ג׳ינס או בלייזר.",
            isFeatured: false
        ),

        // 2. Premium Tee (Bella+Canvas 3001) — ₪159
        Product(
            id: "minimal-soft-cotton-tee",
            collection: .minimal,
            gender: .women,
            category: .tees,
            silhouette: .tee,
            englishName: "OWN Minimal Soft Cotton Tee",
            hebrewTitle: "חולצת טי כותנה רכה פרימיום",
            printfulBlankModel: "Bella+Canvas 3001",
            printfulProductId: 71,
            priceNIS: 159,
            estimatedCostNIS: 81,
            colors: [.stone, .offwhite, .black, .heather],
            fabricSummary: "100% כותנת Airlume סרוקה וטוויה לטבעות, רכה ונושמת במיוחד.",
            careInstructions: "כביסה קרה ב-30 מעלות, הפוכה. גיהוץ עדין לא על ההדפס.",
            description: "חולצת הפרימיום של OWN Minimal מבד רך וקליל שמתאים בדיוק לאקלים הישראלי, עם תפרים צדדיים לגזרה מדויקת. לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: true
        ),
        Product(
            id: "street-urban-fit-tee",
            collection: .street,
            gender: .men,
            category: .tees,
            silhouette: .tee,
            englishName: "OWN Street Urban Fit Tee",
            hebrewTitle: "חולצת טי פרימיום בגזרה מדויקת",
            printfulBlankModel: "Bella+Canvas 3001",
            printfulProductId: 71,
            priceNIS: 159,
            estimatedCostNIS: 81,
            colors: [.navy, .black, .heather, .offwhite],
            fabricSummary: "כותנת Airlume פרימיום 142 גרם/מ״ר, מגע חלק ונושם.",
            careInstructions: "כביסה הפוכה ב-30 מעלות, ללא הלבנה.",
            description: "חולצת טי קלה ונושמת לגברים עם לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה. נוחות מושלמת לימים חמים או כשכבת בסיס.",
            isFeatured: false
        ),

        // 3. Oversize Heavy Tee (Comfort Colors 1717) — ₪179
        Product(
            id: "street-boxy-heavy-tee",
            collection: .street,
            gender: .unisex,
            category: .oversize,
            silhouette: .oversize,
            englishName: "OWN Street Boxy Heavy Tee",
            hebrewTitle: "חולצת אוברסייז כותנה כבדה",
            printfulBlankModel: "Comfort Colors 1717",
            printfulProductId: 586,
            priceNIS: 179,
            estimatedCostNIS: 93,
            colors: [.olive, .black, .stone, .offwhite],
            fabricSummary: "100% כותנה כבדה 207 גרם/מ״ר בצביעת Garment-Dyed למראה עשיר.",
            careInstructions: "כביסה קרה עם צבעים דומים. ייבוש טבעי לשמירה על הגזרה.",
            description: "חולצת האוברסייז המובילה של OWN Street — בד עבה ועמיד, צווארון מחוזק ונפילה משוחררת בסגנון רחוב עכשווי. לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: true
        ),
        Product(
            id: "minimal-relaxed-drape-tee",
            collection: .minimal,
            gender: .women,
            category: .oversize,
            silhouette: .oversize,
            englishName: "OWN Minimal Relaxed Drape Tee",
            hebrewTitle: "חולצת אוברסייז אלגנטית שטופה",
            printfulBlankModel: "Comfort Colors 1717",
            printfulProductId: 586,
            priceNIS: 179,
            estimatedCostNIS: 93,
            colors: [.stone, .offwhite, .olive, .black],
            fabricSummary: "100% כותנה שטופה וכבדה 207 גרם/מ״ר בגימור רך וטבעי.",
            careInstructions: "כביסה קרה ב-30 מעלות, ללא מייבש.",
            description: "נפילה משוחררת ונקייה בצבעי אדמה רגועים — המראה האלגנטי-קז׳ואל של OWN Minimal ליום שלם בעיר. לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: true
        ),

        // 4. Everyday Crewneck Sweatshirt (Gildan 18000) — ₪209
        Product(
            id: "minimal-crewneck",
            collection: .minimal,
            gender: .women,
            category: .sweatshirts,
            silhouette: .crewneck,
            englishName: "OWN Minimal Crewneck",
            hebrewTitle: "סווטשירט צווארון עגול מינימליסטי",
            printfulBlankModel: "Gildan 18000",
            printfulProductId: 145,
            priceNIS: 209,
            estimatedCostNIS: 122,
            colors: [.offwhite, .stone, .heather, .black],
            fabricSummary: "50% כותנה, 50% פוליאסטר פליז רך 271 גרם/מ״ר עם ריב אלסטי.",
            careInstructions: "כביסה ב-30 מעלות הפוכה, ייבוש בשכיבה או תלייה בצל.",
            description: "סווטשירט רך ומחמם לערבים קרירים, בעיצוב נקי ללא כיסים בולטים ובגוונים רגועים. לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: false
        ),
        Product(
            id: "street-daily-fleece-crew",
            collection: .street,
            gender: .men,
            category: .sweatshirts,
            silhouette: .crewneck,
            englishName: "OWN Street Daily Fleece Crew",
            hebrewTitle: "סווטשירט פליז ליומיום",
            printfulBlankModel: "Gildan 18000",
            printfulProductId: 145,
            priceNIS: 209,
            estimatedCostNIS: 122,
            colors: [.heather, .black, .navy, .olive],
            fabricSummary: "תערובת כותנה ופליז עמידה בפני כדוריות, 271 גרם/מ״ר.",
            careInstructions: "כביסה קרה ב-30 מעלות, ללא הלבנה.",
            description: "סווטשירט יומיומי עמיד ונעים למגע, עם תפירה כפולה בכתפיים ובשרוולים למראה חד ומסודר. לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: false
        ),

        // 5. Classic Hoodie (Gildan 18500) — ₪229
        Product(
            id: "street-district-hoodie",
            collection: .street,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "OWN Street District Hoodie",
            hebrewTitle: "קפוצ׳ון רחוב קלאסי",
            printfulBlankModel: "Gildan 18500",
            printfulProductId: 146,
            priceNIS: 229,
            estimatedCostNIS: 134,
            colors: [.black, .heather, .olive, .navy],
            fabricSummary: "50% כותנה, 50% פוליאסטר פליז 271 גרם/מ״ר, כיס קנגורו וקפוצ׳ון כפול.",
            careInstructions: "כביסה הפוכה ב-30 מעלות, תלייה לייבוש.",
            description: "קפוצ׳ון הדגל של OWN Street — חם, נוח ומעוצב עם לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה ובמחיר פטור ממכס.",
            isFeatured: true
        ),
        Product(
            id: "minimal-soft-silhouette-hoodie",
            collection: .minimal,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "OWN Minimal Soft Silhouette Hoodie",
            hebrewTitle: "קפוצ׳ון נקי ורך",
            printfulBlankModel: "Gildan 18500",
            printfulProductId: 146,
            priceNIS: 229,
            estimatedCostNIS: 134,
            colors: [.stone, .offwhite, .black, .heather],
            fabricSummary: "פליז רך מוברש מבפנים 271 גרם/מ״ר, שרוכים תואמי צבע.",
            careInstructions: "כביסה עדינה ב-30 מעלות, הפוכה.",
            description: "קפוצ׳ון אלגנטי ומחבק בצבעי שמנת ואבן — מושלם ליום קז׳ואל מוקפד. לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: false
        ),

        // 6. Premium Hoodie (Cotton Heritage M2580) — ₪245
        Product(
            id: "street-atelier-heavy-hoodie",
            collection: .street,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "OWN Street Atelier Heavy Hoodie",
            hebrewTitle: "קפוצ׳ון כבד פרימיום",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 245,
            estimatedCostNIS: 151,
            colors: [.black, .olive, .stone, .navy],
            fabricSummary: "100% פני כותנה סרוקה, פליז כבד 288 גרם/מ״ר בגזרה יוקרתית.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "הקפוצ׳ון האיכותי ביותר בקולקציה — בד עבה ומובנה עם קפוצ׳ון מעוצב היטב וגימור ברמת בוטיק. לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: true
        ),
        Product(
            id: "minimal-signature-fleece-hoodie",
            collection: .minimal,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "OWN Minimal Signature Fleece Hoodie",
            hebrewTitle: "קפוצ׳ון פרימיום בגימור קטיפתי",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 245,
            estimatedCostNIS: 151,
            colors: [.offwhite, .stone, .navy, .black],
            fabricSummary: "פני 100% כותנה סרוקה רכה, פליז 288 גרם/מ״ר מבפנים.",
            careInstructions: "כביסה קרה עדינה, אין להשתמש במייבש חם.",
            description: "קפוצ׳ון החתימה של OWN Minimal — מרקם קטיפתי מבפנים, צורה נקייה מבחוץ ונשאר מתחת לרף הפטור ממכס בישראל. לוגו OWN קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: false
        )
    ]

    static func product(byId id: String) -> Product? {
        products.first { $0.id == id }
    }

    /// Verified centimeter size charts (chest width, body length, shoulder width in cm)
    static func sizeChart(for silhouette: GarmentSilhouette) -> [SizeMeasurement] {
        switch silhouette {
        case .tee:
            return [
                SizeMeasurement(size: .s, chestCm: "46", lengthCm: "71", shoulderCm: "43"),
                SizeMeasurement(size: .m, chestCm: "51", lengthCm: "74", shoulderCm: "47"),
                SizeMeasurement(size: .l, chestCm: "56", lengthCm: "76", shoulderCm: "51"),
                SizeMeasurement(size: .xl, chestCm: "61", lengthCm: "79", shoulderCm: "55"),
                SizeMeasurement(size: .xxl, chestCm: "66", lengthCm: "81", shoulderCm: "59")
            ]
        case .oversize:
            return [
                SizeMeasurement(size: .s, chestCm: "49", lengthCm: "69", shoulderCm: "46"),
                SizeMeasurement(size: .m, chestCm: "53", lengthCm: "72", shoulderCm: "50"),
                SizeMeasurement(size: .l, chestCm: "58", lengthCm: "75", shoulderCm: "54"),
                SizeMeasurement(size: .xl, chestCm: "63", lengthCm: "78", shoulderCm: "58"),
                SizeMeasurement(size: .xxl, chestCm: "68", lengthCm: "80", shoulderCm: "62")
            ]
        case .crewneck:
            return [
                SizeMeasurement(size: .s, chestCm: "51", lengthCm: "69", shoulderCm: "50"),
                SizeMeasurement(size: .m, chestCm: "56", lengthCm: "71", shoulderCm: "55"),
                SizeMeasurement(size: .l, chestCm: "61", lengthCm: "74", shoulderCm: "60"),
                SizeMeasurement(size: .xl, chestCm: "66", lengthCm: "76", shoulderCm: "65"),
                SizeMeasurement(size: .xxl, chestCm: "71", lengthCm: "79", shoulderCm: "70")
            ]
        case .hoodie:
            return [
                SizeMeasurement(size: .s, chestCm: "52", lengthCm: "69", shoulderCm: "51"),
                SizeMeasurement(size: .m, chestCm: "57", lengthCm: "71", shoulderCm: "56"),
                SizeMeasurement(size: .l, chestCm: "62", lengthCm: "74", shoulderCm: "61"),
                SizeMeasurement(size: .xl, chestCm: "67", lengthCm: "76", shoulderCm: "66"),
                SizeMeasurement(size: .xxl, chestCm: "72", lengthCm: "79", shoulderCm: "71")
            ]
        }
    }
}
