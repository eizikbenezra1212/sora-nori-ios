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
            englishName: "ZQ Street Core Tee",
            hebrewTitle: "חולצת טי רחוב קלאסית",
            garmentBlankModel: "Gildan 5000",
            supplierStyleId: 438,
            priceNIS: 139,
            estimatedCostNIS: 73,
            colors: [.black, .offwhite, .stone, .olive, .washedCharcoal],
            fabricSummary: "100% כותנה סרוקה במשקל 180 גרם/מ״ר, עמידה בכביסות.",
            careInstructions: "כביסה הפוכה ב-30 מעלות. אין לייבש במייבש בחום גבוה.",
            description: "טי-שירט יומיומית בקו נקי עם לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה. יושבת בצורה מחמיאה ומדויקת לכל שעות היום.",
            isFeatured: true
        ),
        Product(
            id: "minimal-studio-essential-tee",
            collection: .minimal,
            gender: .women,
            category: .tees,
            silhouette: .tee,
            englishName: "ZQ Minimal Studio Essential Tee",
            hebrewTitle: "חולצת טי נקייה ליומיום",
            garmentBlankModel: "Gildan 5000",
            supplierStyleId: 438,
            priceNIS: 139,
            estimatedCostNIS: 73,
            colors: [.offwhite, .stone, .black, .navy, .washedCharcoal],
            fabricSummary: "100% כותנה איכותית 180 גרם/מ״ר, מגע יציב ונעים.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "בסיס מלתחה נקי בקולקציית ZQ Minimal עם לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה — משתלבת בקלות עם ג׳ינס או בלייזר.",
            isFeatured: false
        ),

        // 2. Premium Tee (Bella+Canvas 3001) — ₪159
        Product(
            id: "minimal-soft-cotton-tee",
            collection: .minimal,
            gender: .women,
            category: .tees,
            silhouette: .tee,
            englishName: "ZQ Minimal Soft Cotton Tee",
            hebrewTitle: "חולצת טי כותנה רכה פרימיום",
            garmentBlankModel: "Bella+Canvas 3001",
            supplierStyleId: 71,
            priceNIS: 159,
            estimatedCostNIS: 81,
            colors: [.stone, .offwhite, .black, .heather, .washedCharcoal],
            fabricSummary: "100% כותנת Airlume סרוקה וטוויה לטבעות, רכה ונושמת במיוחד.",
            careInstructions: "כביסה קרה ב-30 מעלות, הפוכה. גיהוץ עדין לא על הסמל.",
            description: "חולצת הפרימיום של ZQ Minimal מבד רך וקליל שמתאים בדיוק לאקלים הישראלי, עם תפרים צדדיים לגזרה מדויקת. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: true
        ),
        Product(
            id: "street-urban-fit-tee",
            collection: .street,
            gender: .men,
            category: .tees,
            silhouette: .tee,
            englishName: "ZQ Street Urban Fit Tee",
            hebrewTitle: "חולצת טי פרימיום בגזרה מדויקת",
            garmentBlankModel: "Bella+Canvas 3001",
            supplierStyleId: 71,
            priceNIS: 159,
            estimatedCostNIS: 81,
            colors: [.navy, .black, .heather, .offwhite, .washedCharcoal],
            fabricSummary: "כותנת Airlume פרימיום 142 גרם/מ״ר, מגע חלק ונושם.",
            careInstructions: "כביסה הפוכה ב-30 מעלות, ללא הלבנה.",
            description: "חולצת טי קלה ונושמת לגברים עם לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה. נוחות מושלמת לימים חמים או כשכבת בסיס.",
            isFeatured: false
        ),

        // 3. Oversize Heavy Tee (Comfort Colors 1717) — ₪179
        Product(
            id: "street-boxy-heavy-tee",
            collection: .street,
            gender: .men,
            category: .oversize,
            silhouette: .oversize,
            englishName: "ZQ Street Boxy Heavy Tee",
            hebrewTitle: "חולצת אוברסייז כותנה כבדה",
            garmentBlankModel: "Comfort Colors 1717",
            supplierStyleId: 586,
            priceNIS: 179,
            estimatedCostNIS: 93,
            colors: [.olive, .black, .stone, .offwhite, .washedCharcoal],
            fabricSummary: "100% כותנה כבדה 207 גרם/מ״ר בצביעת Garment-Dyed למראה עשיר.",
            careInstructions: "כביסה קרה עם צבעים דומים. ייבוש טבעי לשמירה על הגזרה.",
            description: "חולצת האוברסייז המובילה של ZQ Street — בד עבה ועמיד, צווארון מחוזק ונפילה משוחררת בסגנון רחוב עכשווי. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: true
        ),
        Product(
            id: "minimal-relaxed-drape-tee",
            collection: .minimal,
            gender: .women,
            category: .oversize,
            silhouette: .oversize,
            englishName: "ZQ Minimal Relaxed Drape Tee",
            hebrewTitle: "חולצת אוברסייז אלגנטית שטופה",
            garmentBlankModel: "Comfort Colors 1717",
            supplierStyleId: 586,
            priceNIS: 179,
            estimatedCostNIS: 93,
            colors: [.stone, .offwhite, .olive, .black, .washedCharcoal],
            fabricSummary: "100% כותנה שטופה וכבדה 207 גרם/מ״ר בגימור רך וטבעי.",
            careInstructions: "כביסה קרה ב-30 מעלות, ללא מייבש.",
            description: "נפילה משוחררת ונקייה בצבעי אדמה רגועים — המראה האלגנטי-קז׳ואל של ZQ Minimal ליום שלם בעיר. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: true
        ),

        // 4. Everyday Crewneck Sweatshirt (Gildan 18000) — ₪209
        Product(
            id: "minimal-crewneck",
            collection: .minimal,
            gender: .women,
            category: .sweatshirts,
            silhouette: .crewneck,
            englishName: "ZQ Minimal Crewneck",
            hebrewTitle: "סווטשירט צווארון עגול מינימליסטי",
            garmentBlankModel: "Gildan 18000",
            supplierStyleId: 145,
            priceNIS: 179,
            estimatedCostNIS: 122,
            colors: [.offwhite, .stone, .heather, .black, .washedCharcoal],
            fabricSummary: "50% כותנה, 50% פוליאסטר פליז רך 271 גרם/מ״ר עם ריב אלסטי.",
            careInstructions: "כביסה ב-30 מעלות הפוכה, ייבוש בשכיבה או תלייה בצל.",
            description: "סווטשירט רך ומחמם לערבים קרירים, בעיצוב נקי ללא כיסים בולטים ובגוונים רגועים. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: false,
            originalPriceNIS: 209
        ),
        Product(
            id: "street-daily-fleece-crew",
            collection: .street,
            gender: .men,
            category: .sweatshirts,
            silhouette: .crewneck,
            englishName: "ZQ Street Daily Fleece Crew",
            hebrewTitle: "סווטשירט פליז ליומיום",
            garmentBlankModel: "Gildan 18000",
            supplierStyleId: 145,
            priceNIS: 179,
            estimatedCostNIS: 122,
            colors: [.heather, .black, .navy, .olive, .washedCharcoal],
            fabricSummary: "תערובת כותנה ופליז עמידה בפני כדוריות, 271 גרם/מ״ר.",
            careInstructions: "כביסה קרה ב-30 מעלות, ללא הלבנה.",
            description: "סווטשירט יומיומי עמיד ונעים למגע, עם תפירה כפולה בכתפיים ובשרוולים למראה חד ומסודר. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: false,
            originalPriceNIS: 209
        ),

        // 5. Classic Hoodie (Gildan 18500) — ₪229
        Product(
            id: "street-district-hoodie",
            collection: .street,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Street District Hoodie",
            hebrewTitle: "קפוצ׳ון רחוב קלאסי",
            garmentBlankModel: "Gildan 18500",
            supplierStyleId: 146,
            priceNIS: 199,
            estimatedCostNIS: 134,
            colors: [.black, .heather, .olive, .navy, .washedCharcoal],
            fabricSummary: "50% כותנה, 50% פוליאסטר פליז 271 גרם/מ״ר, כיס קנגורו וקפוצ׳ון כפול.",
            careInstructions: "כביסה הפוכה ב-30 מעלות, תלייה לייבוש.",
            description: "קפוצ׳ון הדגל של ZQ Street — חם, נוח ומעוצב עם לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה ובמחיר פטור ממכס.",
            isFeatured: true,
            originalPriceNIS: 229
        ),
        Product(
            id: "minimal-soft-silhouette-hoodie",
            collection: .minimal,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Minimal Soft Silhouette Hoodie",
            hebrewTitle: "קפוצ׳ון נקי ורך",
            garmentBlankModel: "Gildan 18500",
            supplierStyleId: 146,
            priceNIS: 199,
            estimatedCostNIS: 134,
            colors: [.stone, .offwhite, .black, .heather, .washedCharcoal],
            fabricSummary: "פליז רך מוברש מבפנים 271 גרם/מ״ר, שרוכים תואמי צבע.",
            careInstructions: "כביסה עדינה ב-30 מעלות, הפוכה.",
            description: "קפוצ׳ון אלגנטי ומחבק בצבעי שמנת ואבן — מושלם ליום קז׳ואל מוקפד. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: false,
            originalPriceNIS: 229
        ),

        // 6. Premium Hoodie (Cotton Heritage M2580) — ₪245
        Product(
            id: "street-atelier-heavy-hoodie",
            collection: .street,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Street Atelier Heavy Hoodie",
            hebrewTitle: "קפוצ׳ון כבד פרימיום",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 151,
            colors: [.black, .olive, .stone, .navy, .washedCharcoal],
            fabricSummary: "100% פני כותנה סרוקה, פליז כבד 288 גרם/מ״ר בגזרה יוקרתית.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "הקפוצ׳ון האיכותי ביותר בקולקציה — בד עבה ומובנה עם קפוצ׳ון מעוצב היטב וגימור ברמת בוטיק. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: true,
            originalPriceNIS: 245
        ),
        Product(
            id: "minimal-signature-fleece-hoodie",
            collection: .minimal,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Minimal Signature Fleece Hoodie",
            hebrewTitle: "קפוצ׳ון פרימיום בגימור קטיפתי",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 151,
            colors: [.offwhite, .stone, .navy, .black, .washedCharcoal],
            fabricSummary: "פני 100% כותנה סרוקה רכה, פליז 288 גרם/מ״ר מבפנים.",
            careInstructions: "כביסה קרה עדינה, אין להשתמש במייבש חם.",
            description: "קפוצ׳ון החתימה של ZQ Minimal — מרקם קטיפתי מבפנים, צורה נקייה מבחוץ ונשאר מתחת לרף הפטור ממכס בישראל. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: false,
            originalPriceNIS: 245
        ),

        // Graphic Edition 01 — ₪239
        Product(
            id: "graphic-wing",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Winged Statue Hoodie",
            hebrewTitle: "קפוצ׳ון פסל מכונף וקשת",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״פסל מכונף וקשת״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: true,
            backArtworkAssetName: "graphic_01_wing",
            originalPriceNIS: 239
        ),

        // Graphic Edition 02 — ₪239
        Product(
            id: "graphic-wave",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Japanese Wave Hoodie",
            hebrewTitle: "קפוצ׳ון גל יפני בתחריט דיו",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״גל יפני בתחריט דיו״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: true,
            backArtworkAssetName: "graphic_02_wave",
            originalPriceNIS: 239
        ),

        // Graphic Edition 03 — ₪239
        Product(
            id: "graphic-eagle",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Roman Eagle Hoodie",
            hebrewTitle: "קפוצ׳ון נשר רומאי",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״נשר רומאי״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_03_eagle",
            originalPriceNIS: 239
        ),

        // Graphic Edition 04 — ₪245
        Product(
            id: "graphic-atlas",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Atlas Hoodie",
            hebrewTitle: "קפוצ׳ון אטלס והגלובוס השמימי",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 215,
            estimatedCostNIS: 160,
            colors: [.black, .washedCharcoal, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״אטלס והגלובוס השמימי״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: true,
            backArtworkAssetName: "graphic_04_atlas",
            originalPriceNIS: 245
        ),

        // Graphic Edition 05 — ₪239
        Product(
            id: "graphic-ronin",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Ronin Hoodie",
            hebrewTitle: "קפוצ׳ון סמוראי מול ירח מלא",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״סמוראי מול ירח מלא״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_05_ronin",
            originalPriceNIS: 239
        ),

        // Graphic Edition 06 — ₪245
        Product(
            id: "graphic-kintsugi",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Kintsugi Hoodie",
            hebrewTitle: "קפוצ׳ון פסל שיש קינטסוגי",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 215,
            estimatedCostNIS: 160,
            colors: [.black, .washedCharcoal, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״פסל שיש קינטסוגי״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_06_kintsugi",
            originalPriceNIS: 245
        ),

        // Graphic Edition 07 — ₪239
        Product(
            id: "graphic-rosette",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Rose Window Hoodie",
            hebrewTitle: "קפוצ׳ון חלון רוזטה גותי",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.offwhite, .black, .washedCharcoal, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״חלון רוזטה גותי״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_07_rosette",
            originalPriceNIS: 239
        ),

        // Graphic Edition 08 — ₪239
        Product(
            id: "graphic-lion",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Lion Hoodie",
            hebrewTitle: "קפוצ׳ון ראש אריה גיאומטרי",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.olive, .black, .washedCharcoal, .offwhite],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״ראש אריה גיאומטרי״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_08_lion",
            originalPriceNIS: 239
        ),

        // Graphic Edition 09 — ₪245
        Product(
            id: "graphic-astrolabe",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Celestial Compass Hoodie",
            hebrewTitle: "קפוצ׳ון מצפן שמימי ומופעי ירח",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 215,
            estimatedCostNIS: 160,
            colors: [.navy, .black, .washedCharcoal, .offwhite],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״מצפן שמימי ומופעי ירח״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_09_astrolabe",
            originalPriceNIS: 245
        ),

        // Graphic Edition 10 — ₪239
        Product(
            id: "graphic-hands",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Classical Hands Hoodie",
            hebrewTitle: "קפוצ׳ון ידיים קלאסיות במסגרת",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״ידיים קלאסיות במסגרת״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_10_hands",
            originalPriceNIS: 239
        ),

        // Graphic Edition 11 — ₪239
        Product(
            id: "graphic-koi",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Twin Koi Hoodie",
            hebrewTitle: "קפוצ׳ון שני דגי קוי במעגל",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.stone, .black, .washedCharcoal, .offwhite],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״שני דגי קוי במעגל״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_11_koi",
            originalPriceNIS: 239
        ),

        // Graphic Edition 12 — ₪245
        Product(
            id: "graphic-phoenix",
            collection: .graphic,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Phoenix Hoodie",
            hebrewTitle: "קפוצ׳ון עוף החול פרוש כנפיים",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 215,
            estimatedCostNIS: 160,
            colors: [.black, .washedCharcoal, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על הסמל.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״עוף החול פרוש כנפיים״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_12_phoenix",
            originalPriceNIS: 245
        ),

        // MARK: - Pants Lineup (מכנסיים)

        Product(
            id: "pants-heavy-sweatpants",
            collection: .street,
            gender: .men,
            category: .bottoms,
            silhouette: .sweatpants,
            englishName: "ZQ Street Heavyweight Oversized Sweatpants",
            hebrewTitle: "מכנסי טרנינג כבדים אוברסייז",
            garmentBlankModel: "",
            supplierStyleId: 0,
            priceNIS: 199,
            estimatedCostNIS: 140,
            colors: [.black, .heather, .washedCharcoal, .stone],
            fabricSummary: "פליז כותנה כבד 380 גרם/מ״ר, מותן אלסטי רחב עם שרוך טונאלי וכיסי צד.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "מכנסי טרנינג כבדים מקולקציית ZQ Street בגזרת אוברסייז מרווחת, עם סמל ZQ עדינה ובולטת בירך שמאל. משתלבים עם קפוצ׳וני ZQ Street.",
            isFeatured: true,
            originalPriceNIS: 229
        ),

        Product(
            id: "pants-minimal-cargo",
            collection: .street,
            gender: .men,
            category: .bottoms,
            silhouette: .cargo,
            englishName: "ZQ Street Minimalist Cargo Pants",
            hebrewTitle: "מכנסי קרגו מינימליסטיים",
            garmentBlankModel: "",
            supplierStyleId: 0,
            priceNIS: 209,
            estimatedCostNIS: 150,
            colors: [.black, .olive, .stone, .washedCharcoal],
            fabricSummary: "טוויל כותנה עמיד ונושם 260 גרם/מ״ר, כיסי קרגו נקיים עם דש ושוליים מתכווננים.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל, גיהוץ בחום נמוך.",
            description: "מכנסי קרגו לגברים בקווים נקיים ומינימליסטיים, גזרה ישרה ונוחה, עם סמל ZQ כסופה קטנה בירך שמאל.",
            isFeatured: false,
            originalPriceNIS: 245
        ),

        Product(
            id: "pants-elegant-chino",
            collection: .minimal,
            gender: .men,
            category: .bottoms,
            silhouette: .chino,
            englishName: "ZQ Minimal Elegant Chino Pants",
            hebrewTitle: "מכנסי צ׳ינו אלגנטיים",
            garmentBlankModel: "",
            supplierStyleId: 0,
            priceNIS: 239,
            estimatedCostNIS: 145,
            colors: [.stone, .black, .navy, .olive],
            fabricSummary: "כותנת צ׳ינו מחויטת ורכה 250 גרם/מ״ר עם מעט אלסטן לנוחות תנועה.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל, גיהוץ בחום בינוני.",
            description: "מכנסי צ׳ינו אלגנטיים לגברים מקולקציית ZQ Minimal בגזרה ישרה ומחויטת, עם סמל ZQ טונאלית עדינה בירך שמאל.",
            isFeatured: false
        ),

        Product(
            id: "pants-heavy-shorts",
            collection: .street,
            gender: .men,
            category: .bottoms,
            silhouette: .shorts,
            englishName: "ZQ Street Heavyweight Cotton Shorts",
            hebrewTitle: "מכנסי שורט כותנה כבדה",
            garmentBlankModel: "",
            supplierStyleId: 0,
            priceNIS: 169,
            estimatedCostNIS: 98,
            colors: [.black, .heather, .washedCharcoal, .olive],
            fabricSummary: "ג׳רסי כותנה כבד 320 גרם/מ״ר, מותן אלסטי עם שרוך וכיסי צד.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "מכנסי שורט מכותנה כבדה באורך ברך, גזרה מרווחת ונקייה, עם סמל ZQ עדינה בירך שמאל.",
            isFeatured: true
        ),

        Product(
            id: "pants-women-wide",
            collection: .minimal,
            gender: .women,
            category: .bottoms,
            silhouette: .widePants,
            englishName: "ZQ Minimal Elegant Wide-Leg Pants",
            hebrewTitle: "מכנסיים רחבים אלגנטיים",
            garmentBlankModel: "",
            supplierStyleId: 0,
            priceNIS: 199,
            estimatedCostNIS: 138,
            colors: [.stone, .black, .offwhite, .navy],
            fabricSummary: "בד מחויט נופל באלגנטיות 240 גרם/מ״ר, מותן גבוה עם סגירה נסתרת וקפל קדמי.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל, גיהוץ בחום נמוך.",
            description: "מכנסיים רחבים אלגנטיים לנשים מקולקציית ZQ Minimal, גזרה גבוהה שמאריכה את הצללית, עם סמל ZQ טונאלית עדינה בירך שמאל.",
            isFeatured: true,
            originalPriceNIS: 229
        ),

        // MARK: - Dedicated Women's Line (קו נשים)

        // Women 01 — ₪139
        Product(
            id: "women-crop-top",
            collection: .minimal,
            gender: .women,
            category: .cropsAndTanks,
            silhouette: .cropTop,
            englishName: "ZQ Minimal Ribbed Crop Top",
            hebrewTitle: "קרופ-טופ ריב אלגנטי",
            garmentBlankModel: "Women's Ribbed Crop Top",
            supplierStyleId: 0,
            priceNIS: 139,
            estimatedCostNIS: 78,
            colors: [.offwhite, .black, .stone, .olive],
            fabricSummary: "95% כותנה סרוקה, 5% אלסטן, סריגת ריב עדינה ונושמת 230 גרם/מ״ר.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל לשמירה על הגמישות.",
            description: "קרופ-טופ ריב נשי בגזרה צמודה ומחמיאה מקולקציית ZQ Minimal, עם סמל ZQ עדינה ובולטת בחזה שמאל. מושלם לבד או מתחת לג׳קט.",
            isFeatured: true
        ),

        // Women 02 — ₪129
        Product(
            id: "women-rib-tank",
            collection: .minimal,
            gender: .women,
            category: .cropsAndTanks,
            silhouette: .ribTank,
            englishName: "ZQ Minimal Fitted Rib Tank",
            hebrewTitle: "גופיית ריב מחמיאה",
            garmentBlankModel: "Women's Fitted Rib Tank",
            supplierStyleId: 0,
            priceNIS: 129,
            estimatedCostNIS: 72,
            colors: [.offwhite, .black, .stone, .navy],
            fabricSummary: "95% כותנה רכה, 5% אלסטן, סריגת ריב אלסטית איכותית שאינה שקופה.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל.",
            description: "גופיית ריב מינימליסטית בגזרה נשית מחמיאה עם מפתח עגול נקי וכתפיות רחבות. מעוטרת בסמל ZQ טונאלית קטנה בצד החזה.",
            isFeatured: true
        ),

        // Women 03 — ₪219
        Product(
            id: "women-cropped-hoodie",
            collection: .street,
            gender: .women,
            category: .hoodies,
            silhouette: .croppedHoodie,
            englishName: "ZQ Street Cropped Hoodie",
            hebrewTitle: "קפוצ׳ון קרופ פרימיום",
            garmentBlankModel: "Women's Heavyweight Cropped Hoodie",
            supplierStyleId: 0,
            priceNIS: 189,
            estimatedCostNIS: 138,
            colors: [.washedCharcoal, .offwhite, .black, .stone],
            fabricSummary: "פליז כבד ורך 320 גרם/מ״ר, 80% כותנה סרוקה 20% פוליאסטר, גזרה בוקסית קרופ.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "קפוצ׳ון קרופ פרימיום לנשים מקולקציית ZQ Street עם כובע מבני ללא שרוכים, כתף נופלת וסמל ZQ כסופה בולטת בחזה שמאל.",
            isFeatured: true,
            originalPriceNIS: 219
        ),

        // Women 04 — ₪199
        Product(
            id: "women-cropped-sweatshirt",
            collection: .minimal,
            gender: .women,
            category: .sweatshirts,
            silhouette: .croppedSweatshirt,
            englishName: "ZQ Minimal Cropped Sweatshirt",
            hebrewTitle: "סווטשירט קרופ רך",
            garmentBlankModel: "Women's Cropped Crewneck Sweatshirt",
            supplierStyleId: 0,
            priceNIS: 169,
            estimatedCostNIS: 124,
            colors: [.stone, .offwhite, .black, .heather],
            fabricSummary: "פליז כותנה מוברש ורך 300 גרם/מ״ר, שולי ריב אלסטיים במותן ובשרוולים.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "סווטשירט קרופ רך ואלגנטי לנשים בגזרה נשית מאוזנת שמחמיאה למותן גבוה, עם סמל ZQ עדינה בצד החזה.",
            isFeatured: false,
            originalPriceNIS: 199
        ),

        // Women 05 — ₪189
        Product(
            id: "women-high-leggings",
            collection: .minimal,
            gender: .women,
            category: .bottoms,
            silhouette: .leggings,
            englishName: "ZQ Minimal High-Waisted Leggings",
            hebrewTitle: "טייץ גבוה מעצב",
            garmentBlankModel: "Women's High-Waisted Sculpting Leggings",
            supplierStyleId: 0,
            priceNIS: 189,
            estimatedCostNIS: 112,
            colors: [.black, .olive, .navy, .washedCharcoal],
            fabricSummary: "בד אינטרלוק מט מעצב 270 גרם/מ״ר, 78% ניילון מיקרופייבר 22% אלסטן, אטום לחלוטין.",
            careInstructions: "כביסה קרה ב-30 מעלות ללא מרכך, ייבוש בצל.",
            description: "טייץ גבוה מעצב בגימור מט יוקרתי עם חגורת מותן רחבה ותומכת שיושבת בצורה מושלמת ליומיום ולסטודיו. כולל סמל ZQ קטנה בירך שמאל.",
            isFeatured: true
        ),

        // Women 06 — ₪219
        Product(
            id: "women-relaxed-joggers",
            collection: .street,
            gender: .women,
            category: .bottoms,
            silhouette: .joggers,
            englishName: "ZQ Street Relaxed Women's Joggers",
            hebrewTitle: "מכנסי טרנינג בגזרה נשית",
            garmentBlankModel: "Women's Heavyweight Fleece Joggers",
            supplierStyleId: 0,
            priceNIS: 189,
            estimatedCostNIS: 135,
            colors: [.heather, .black, .stone, .washedCharcoal],
            fabricSummary: "פליז כותנה כבד 310 גרם/מ״ר, מותן גבוה אלסטי עם שרוך טונאלי וכיסי צד עמוקים.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "מכנסי טרנינג פרימיום בגזרה נשית מרווחת עם מותן גבוה וגימור גומי מדויק בקרסול. משתלבים מושלם עם קפוצ׳ון הקרופ של ZQ Street.",
            isFeatured: false,
            originalPriceNIS: 219
        ),

        // MARK: - Women's Line Expansion (Build 11)

        // Women 07 — ₪229
        Product(
            id: "women-crop-zip-hoodie",
            collection: .street,
            gender: .women,
            category: .hoodies,
            silhouette: .cropZipHoodie,
            englishName: "ZQ Street Crop Zip Hoodie",
            hebrewTitle: "קפוצ׳ון קרופ עם רוכסן",
            garmentBlankModel: "Lane Seven LS88003",
            supplierStyleId: 1775,
            priceNIS: 189,
            estimatedCostNIS: 118,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פליז כותנה רך 300 גרם/מ״ר, רוכסן קדמי מלא בגימור כסוף מט, שולי ריב אלסטיים.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "קפוצ׳ון קרופ עם רוכסן לנשים מקולקציית ZQ Street, גזרה בוקסית קצרה עם כתף נופלת ורוכסן קדמי מלא. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: true,
            originalPriceNIS: 229
        ),

        // Women 08 — ₪159
        Product(
            id: "women-washed-crop-tee",
            collection: .street,
            gender: .women,
            category: .cropsAndTanks,
            silhouette: .washedCropTee,
            englishName: "ZQ Street Washed Crop Tee",
            hebrewTitle: "חולצת קרופ שטופה אוברסייז",
            garmentBlankModel: "Lane Seven LS86000GD",
            supplierStyleId: 1776,
            priceNIS: 159,
            estimatedCostNIS: 82,
            colors: [.washedCharcoal, .stone, .black, .offwhite],
            fabricSummary: "100% כותנה שטופה וכבדה 220 גרם/מ״ר בגימור וינטג׳ רך.",
            careInstructions: "כביסה קרה עם צבעים דומים, ייבוש בצל.",
            description: "חולצת קרופ שטופה אוברסייז לנשים בגזרה בוקסית משוחררת עם כתף נופלת, מושלמת עם טייץ גבוה או מכנסיים רחבים. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: true
        ),

        // Women 09 — ₪179
        Product(
            id: "women-heavy-long-sleeve",
            collection: .minimal,
            gender: .women,
            category: .tees,
            silhouette: .longSleeve,
            englishName: "ZQ Minimal Heavy Long Sleeve",
            hebrewTitle: "חולצת שרוול ארוך כותנה כבדה",
            garmentBlankModel: "Comfort Colors 6014",
            supplierStyleId: 753,
            priceNIS: 179,
            estimatedCostNIS: 92,
            colors: [.offwhite, .stone, .black, .olive],
            fabricSummary: "100% כותנה כבדה שטופה 181 גרם/מ״ר, צווארון ריב מחוזק ושרוולים ארוכים.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל.",
            description: "חולצת שרוול ארוך מכותנה כבדה לנשים מקולקציית ZQ Minimal, גזרה משוחררת ונקייה בגוונים רגועים לשכבות של סתיו וחורף. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: false
        ),

        // Women 10 — ₪149
        Product(
            id: "women-biker-shorts",
            collection: .minimal,
            gender: .women,
            category: .bottoms,
            silhouette: .bikerShorts,
            englishName: "ZQ Minimal Biker Shorts",
            hebrewTitle: "מכנסי בייקר שורט",
            garmentBlankModel: "Premium Stretch 507",
            supplierStyleId: 507,
            priceNIS: 179,
            estimatedCostNIS: 93,
            colors: [.black, .stone, .washedCharcoal],
            fabricSummary: "בד סטרץ׳ מעצב 250 גרם/מ״ר, 82% פוליאסטר 18% אלסטן, מותן גבוה ורחב.",
            careInstructions: "כביסה קרה ב-30 מעלות ללא מרכך, ייבוש בצל.",
            description: "מכנסי בייקר שורט לנשים בגזרה גבוהה ומעצבת עד אמצע הירך, בגימור מט חלק שנשאר במקום לאורך כל היום. סמל ZQ קטנה בירך שמאל.",
            isFeatured: false
        ),

        // Women 11 — ₪149
        Product(
            id: "women-longline-bra",
            collection: .minimal,
            gender: .women,
            category: .cropsAndTanks,
            silhouette: .longlineBra,
            englishName: "ZQ Minimal Longline Bra",
            hebrewTitle: "גוזיית ספורט ארוכה",
            garmentBlankModel: "Premium Sculpt 477",
            supplierStyleId: 477,
            priceNIS: 219,
            estimatedCostNIS: 157,
            colors: [.black, .offwhite, .stone],
            fabricSummary: "בד סטרץ׳ מעצב ורך 240 גרם/מ״ר, 80% פוליאסטר 20% אלסטן, פס תחתון רחב.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "גוזיית ספורט ארוכה לנשים מקולקציית ZQ Minimal עם מחשוף עגול נקי, כתפיות רחבות ותמיכה נוחה לסטודיו וליומיום. סמל ZQ טונאלית קטנה בצד החזה.",
            isFeatured: false
        ),

        // Women 12 — ₪209
        Product(
            id: "women-cotton-tee-dress",
            collection: .minimal,
            gender: .women,
            category: .dresses,
            silhouette: .teeDress,
            englishName: "ZQ Minimal Cotton Tee Dress",
            hebrewTitle: "שמלת טי כותנה אלגנטית",
            garmentBlankModel: "Cotton Atelier 1476",
            supplierStyleId: 1476,
            priceNIS: 209,
            estimatedCostNIS: 106,
            colors: [.black, .stone, .offwhite],
            fabricSummary: "100% כותנה רכה ונושמת 180 גרם/מ״ר, גזרה ישרה משוחררת עד הברך.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל.",
            description: "שמלת טי כותנה אלגנטית לנשים בגזרה משוחררת ונקייה, נוחה ליום שלם ומתאימה לסניקרס או לסנדלים. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: true
        ),

        // Women 13 — ₪219
        Product(
            id: "women-bodycon-dress",
            collection: .minimal,
            gender: .women,
            category: .dresses,
            silhouette: .bodyconDress,
            englishName: "ZQ Minimal Bodycon Dress",
            hebrewTitle: "שמלת מידי צמודה",
            garmentBlankModel: "Sculpt Cotton 1478",
            supplierStyleId: 1478,
            priceNIS: 219,
            estimatedCostNIS: 112,
            colors: [.black, .stone, .washedCharcoal],
            fabricSummary: "כותנה עם אלסטן 220 גרם/מ״ר, גמישה ומחמיאה, אורך מידי מתחת לברך.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל לשמירה על הגמישות.",
            description: "שמלת מידי צמודה לנשים מקולקציית ZQ Minimal, גזרה מחמיאה שמלווה את הגוף בקו נקי ואלגנטי לערב ולאירועים. לוגו ZQ קטן בעיצוב מינימליסטי בצד שמאל של החזה.",
            isFeatured: true
        ),

        // Women 14 — ₪179
        Product(
            id: "women-skater-skirt",
            collection: .minimal,
            gender: .women,
            category: .dresses,
            silhouette: .skaterSkirt,
            englishName: "ZQ Minimal Skater Skirt",
            hebrewTitle: "חצאית מיני סקייטר נקייה",
            garmentBlankModel: "Atelier Skirt 314",
            supplierStyleId: 314,
            priceNIS: 199,
            estimatedCostNIS: 101,
            colors: [.black, .stone, .offwhite],
            fabricSummary: "בד סטרץ׳ חלק 230 גרם/מ״ר, מותן גבוה ורחב עם נפילה מתרחבת.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל.",
            description: "חצאית מיני סקייטר נקייה לנשים עם מותן גבוה ונפילה מתרחבת ועדינה, משתלבת עם קרופ-טופ או סווטשירט. סמל ZQ קטנה בירך שמאל.",
            isFeatured: false
        ),

        // Women Graphic Edition 02 — ₪239
        Product(
            id: "women-graphic-wave",
            collection: .graphic,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Women Graphic Japanese Wave Hoodie",
            hebrewTitle: "קפוצ׳ון גל יפני לנשים",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על איור הגב.",
            description: "קפוצ׳ון ZQ Graphic Edition לנשים עם איור ״גל יפני בתחריט דיו״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: true,
            backArtworkAssetName: "graphic_02_wave",
            originalPriceNIS: 239
        ),

        // Women Graphic Edition 06 — ₪245
        Product(
            id: "women-graphic-kintsugi",
            collection: .graphic,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Women Graphic Kintsugi Hoodie",
            hebrewTitle: "קפוצ׳ון פסל שיש קינטסוגי לנשים",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 215,
            estimatedCostNIS: 160,
            colors: [.black, .washedCharcoal, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על איור הגב.",
            description: "קפוצ׳ון ZQ Graphic Edition לנשים עם איור ״פסל שיש קינטסוגי״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_06_kintsugi",
            originalPriceNIS: 245
        ),

        // Women Graphic Edition 07 — ₪239
        Product(
            id: "women-graphic-rosette",
            collection: .graphic,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Women Graphic Rose Window Hoodie",
            hebrewTitle: "קפוצ׳ון חלון רוזטה גותי לנשים",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 209,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על איור הגב.",
            description: "קפוצ׳ון ZQ Graphic Edition לנשים עם איור ״חלון רוזטה גותי״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_07_rosette",
            originalPriceNIS: 239
        ),

        // Women Graphic Edition 12 — ₪245
        Product(
            id: "women-graphic-phoenix",
            collection: .graphic,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Women Graphic Phoenix Hoodie",
            hebrewTitle: "קפוצ׳ון עוף החול לנשים",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 215,
            estimatedCostNIS: 160,
            colors: [.black, .washedCharcoal, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על איור הגב.",
            description: "קפוצ׳ון ZQ Graphic Edition לנשים עם איור ״עוף החול פרוש כנפיים״ על הגב. סמל ZQ בולט בחזה שמאל + איור פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: true,
            backArtworkAssetName: "graphic_12_phoenix",
            originalPriceNIS: 245
        ),

        // MARK: - Jackets, Hoodies & Shoes (Build 16) — strict men / women separation

        // Men — ז׳קט בומבר שחור — ₪239 (winter sale, was ₪289)
        Product(
            id: "men-bomber-jacket-black",
            collection: .street,
            gender: .men,
            category: .jackets,
            silhouette: .bomber,
            englishName: "ZQ Street Bomber Jacket",
            hebrewTitle: "ז׳קט בומבר שחור",
            garmentBlankModel: "Shaka Wear SHBJ",
            supplierStyleId: 1769,
            priceNIS: 239,
            estimatedCostNIS: 195,
            colors: [.black],
            fabricSummary: "מעטפת ניילון עמידה עם בטנה פנימית, צווארון, חפתים ושוליים בריב, רוכסן קדמי וכיס בשרוול.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש באוויר.",
            description: "ז׳קט בומבר קלאסי לגברים בקו נקי ומינימליסטי, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. שכבה אלגנטית לימים קרירים, משתלבת עם ג׳ינס או מכנסיים מחויטים.",
            isFeatured: true,
            imageAssetOverride: "zq_men_bomber_black",
            originalPriceNIS: 289
        ),

        // Men — קפוצ׳ון פרימיום שחור — ₪179 (winter sale, was ₪229)
        Product(
            id: "men-premium-hoodie-black",
            collection: .street,
            gender: .men,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Street Premium Hoodie",
            hebrewTitle: "קפוצ׳ון פרימיום שחור",
            garmentBlankModel: "Cotton Heritage M2580",
            supplierStyleId: 380,
            priceNIS: 179,
            estimatedCostNIS: 112,
            colors: [.black],
            fabricSummary: "פליז כותנה פרימיום רך ועבה, קפוצ׳ון דו-שכבתי וכיס קדמי.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "קפוצ׳ון פרימיום שחור לגברים בגזרה נקייה ומרווחת, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. בד איכותי ומראה שקט ויוקרתי לחורף.",
            isFeatured: true,
            imageAssetOverride: "zq_men_premium_hoodie_black",
            originalPriceNIS: 229
        ),

        // Men — סניקרס שרוכים לבנות — ₪225
        Product(
            id: "men-laceup-sneakers-white",
            collection: .street,
            gender: .men,
            category: .shoes,
            silhouette: .shoeLaceUp,
            englishName: "ZQ Men Lace-Up Sneakers",
            hebrewTitle: "סניקרס שרוכים לבנות",
            garmentBlankModel: "Men's Lace-Up Canvas Shoes",
            supplierStyleId: 578,
            priceNIS: 225,
            estimatedCostNIS: 152,
            colors: [.white],
            fabricSummary: "גפה קנבס נושמת, סוליה לבנה גמישה, מדרס רך וצווארון מרופד.",
            careInstructions: "ניקוי עדין במטלית לחה.",
            description: "סניקרס שרוכים לבנות לגברים בקו נקי ומינימליסטי, עם סמל ZQ קטן ומינימליסטי בצד הנעל. משתלבות עם כל מראה, מג׳ינס ועד מכנסיים מחויטים.",
            isFeatured: true,
            imageAssetOverride: "zq_men_laceup_white"
        ),

        // Men — סניקרס ספורט שחורות — ₪225
        Product(
            id: "men-athletic-sneakers-black",
            collection: .street,
            gender: .men,
            category: .shoes,
            silhouette: .shoeAthletic,
            englishName: "ZQ Men Athletic Sneakers",
            hebrewTitle: "סניקרס ספורט שחורות",
            garmentBlankModel: "Men's Athletic Shoes",
            supplierStyleId: 657,
            priceNIS: 225,
            estimatedCostNIS: 152,
            colors: [.black],
            fabricSummary: "גפה סרוגה קלילה ונושמת, סוליה גמישה, מדרס רך וצווארון מרופד.",
            careInstructions: "ניקוי עדין במטלית לחה.",
            description: "סניקרס ספורט שחורות לגברים בפרופיל נמוך ואלגנטי, עם סמל ZQ קטן ומינימליסטי בצד הנעל. קלילות ונוחות ליומיום ולתנועה.",
            isFeatured: false,
            imageAssetOverride: "zq_men_athletic_black"
        ),

        // Women — ז׳קט בומבר זית — ₪239 (winter sale, was ₪289)
        Product(
            id: "women-bomber-jacket-olive",
            collection: .minimal,
            gender: .women,
            category: .jackets,
            silhouette: .bomber,
            englishName: "ZQ Minimal Olive Bomber Jacket",
            hebrewTitle: "ז׳קט בומבר זית",
            garmentBlankModel: "Shaka Wear SHBJ",
            supplierStyleId: 1769,
            priceNIS: 239,
            estimatedCostNIS: 195,
            colors: [.olive],
            fabricSummary: "מעטפת ניילון עמידה עם בטנה פנימית, צווארון, חפתים ושוליים בריב, רוכסן קדמי וכיס בשרוול.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש באוויר.",
            description: "ז׳קט בומבר לנשים בגוון זית רגוע ובקו נקי, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. שכבה אלגנטית לימים קרירים מעל סוודר או שמלה.",
            isFeatured: true,
            imageAssetOverride: "zq_women_bomber_olive",
            originalPriceNIS: 289
        ),

        // Women — קפוצ׳ון רוכסן קרופ אבן — ₪179 (winter sale, was ₪229)
        Product(
            id: "women-crop-zip-hoodie-stone",
            collection: .minimal,
            gender: .women,
            category: .hoodies,
            silhouette: .cropZipHoodie,
            englishName: "ZQ Minimal Stone Crop Zip Hoodie",
            hebrewTitle: "קפוצ׳ון רוכסן קרופ אבן",
            garmentBlankModel: "Lane Seven LS88003",
            supplierStyleId: 1775,
            priceNIS: 179,
            estimatedCostNIS: 112,
            colors: [.stone],
            fabricSummary: "פליז כותנה רך, רוכסן קדמי מלא, קפוצ׳ון וגזרת קרופ משוחררת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "קפוצ׳ון קרופ עם רוכסן לנשים בגוון אבן רך, בגזרה נקייה ומחמיאה, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. משתלב עם טייץ, ג׳ינס או חצאית.",
            isFeatured: true,
            imageAssetOverride: "zq_women_crop_zip_stone",
            originalPriceNIS: 229
        ),

        // Women — סניקרס שרוכים לבנות — ₪225
        Product(
            id: "women-laceup-sneakers-white",
            collection: .minimal,
            gender: .women,
            category: .shoes,
            silhouette: .shoeLaceUp,
            englishName: "ZQ Women Lace-Up Sneakers",
            hebrewTitle: "סניקרס שרוכים לבנות",
            garmentBlankModel: "Women's Lace-Up Canvas Shoes",
            supplierStyleId: 579,
            priceNIS: 225,
            estimatedCostNIS: 152,
            colors: [.white],
            fabricSummary: "גפה קנבס נושמת, סוליה לבנה גמישה, מדרס רך וצווארון מרופד.",
            careInstructions: "ניקוי עדין במטלית לחה.",
            description: "סניקרס שרוכים לבנות לנשים בקו נקי ומינימליסטי, עם סמל ZQ קטן ומינימליסטי בצד הנעל. משתלבות עם ג׳ינס, שמלות ומכנסיים רחבים.",
            isFeatured: true,
            imageAssetOverride: "zq_women_laceup_white"
        ),

        // Women — סניקרס סליפ-און שחורות — ₪219
        Product(
            id: "women-slipon-sneakers-black",
            collection: .minimal,
            gender: .women,
            category: .shoes,
            silhouette: .shoeSlipOn,
            englishName: "ZQ Women Slip-On Sneakers",
            hebrewTitle: "סניקרס סליפ-און שחורות",
            garmentBlankModel: "Women's Slip-On Canvas Shoes",
            supplierStyleId: 575,
            priceNIS: 219,
            estimatedCostNIS: 149,
            colors: [.black],
            fabricSummary: "גפה קנבס עם גומי צד נוח, סוליה לבנה גמישה ומדרס רך.",
            careInstructions: "ניקוי עדין במטלית לחה.",
            description: "סניקרס סליפ-און שחורות לנשים, קלות לנעילה ובקו נקי ואלגנטי, עם סמל ZQ קטן ומינימליסטי בצד הנעל. סוליה לבנה למראה רענן.",
            isFeatured: false,
            imageAssetOverride: "zq_women_slipon_black"
        ),

        // MARK: - ZQ Summer 2026 Collection (Build 17) — strict men / women separation (regular price)

        // Men 1 — ז׳קט רוח דוחה מים שחור — ₪159 (S, L, XL, 2XL in stock)
        Product(
            id: "men-summer-windbreaker-black",
            collection: .street,
            gender: .men,
            category: .jackets,
            silhouette: .windbreaker,
            englishName: "ZQ Summer Windbreaker Black",
            hebrewTitle: "ז׳קט רוח דוחה מים שחור",
            garmentBlankModel: "SOL'S 32000",
            supplierStyleId: 661,
            priceNIS: 159,
            estimatedCostNIS: 69,
            colors: [.black],
            fabricSummary: "בד ניילון קל משקל ודוחה מים, רוכסן קדמי מלא, צווארון גבוה וכיסי צד עם רוכסן.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש באוויר.",
            description: "ז׳קט רוח קליל לגברים בגזרה נקייה ומדויקת, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. שכבה עליונה אידיאלית לערבי קיץ ולנסיעות.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_men_windbreaker_black",
            sizesOverride: [.s, .l, .xl, .xxl]
        ),

        // Men 2 — ז׳קט רוח דוחה מים כחול נייבי — ₪159
        Product(
            id: "men-summer-windbreaker-navy",
            collection: .minimal,
            gender: .men,
            category: .jackets,
            silhouette: .windbreaker,
            englishName: "ZQ Summer Windbreaker Navy",
            hebrewTitle: "ז׳קט רוח דוחה מים כחול נייבי",
            garmentBlankModel: "SOL'S 32000",
            supplierStyleId: 661,
            priceNIS: 159,
            estimatedCostNIS: 69,
            colors: [.navy],
            fabricSummary: "בד ניילון קל משקל ודוחה מים, רוכסן קדמי מלא, צווארון גבוה וכיסי צד עם רוכסן.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש באוויר.",
            description: "ז׳קט רוח קליל בגוון כחול נייבי עמוק לגברים, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. אלגנטיות שקטה לערבי הקיץ.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_men_windbreaker_navy",
            sizesOverride: [.s, .m, .l, .xl, .xxl]
        ),

        // Men 3 — טי שירט כותנה כבדה שנהב — ₪125
        Product(
            id: "men-summer-tee-ivory",
            collection: .minimal,
            gender: .men,
            category: .tees,
            silhouette: .tee,
            englishName: "ZQ Heavyweight Tee Ivory",
            hebrewTitle: "טי שירט כותנה כבדה שנהב",
            garmentBlankModel: "Comfort Colors 1717",
            supplierStyleId: 586,
            priceNIS: 125,
            estimatedCostNIS: 57,
            colors: [.offwhite],
            fabricSummary: "100% כותנה כבדה ושטופה במגע רך, צווארון ריב יציב וגזרה קלאסית נוחה.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "חולצת טי מכותנה כבדה בגוון שנהב חם לגברים, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. בסיס מושלם לכל לוק קיצי.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_men_tee_ivory",
            sizesOverride: [.s, .m, .l, .xl, .xxl]
        ),

        // Men 4 — טי שירט אוברסייז אפור שדואו — ₪125
        Product(
            id: "men-summer-tee-shadow",
            collection: .street,
            gender: .men,
            category: .oversize,
            silhouette: .oversize,
            englishName: "ZQ Oversized Drop-Shoulder Tee Shadow",
            hebrewTitle: "טי שירט אוברסייז אפור שדואו",
            garmentBlankModel: "Shaka Wear SHGDD",
            supplierStyleId: 1626,
            priceNIS: 125,
            estimatedCostNIS: 69,
            colors: [.washedCharcoal],
            fabricSummary: "כותנה כבדה בגימור שטוף, כתף שמוטה וגזרת אוברסייז מרווחת עם צווארון ריב עבה.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "טי שירט אוברסייז לגברים בגוון אפור שדואו שטוף, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. נוכחות נקייה וסטריט יוקרתי לקיץ.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_men_tee_shadow",
            sizesOverride: [.s, .m, .l, .xl, .xxl]
        ),

        // Men 5 — חולצת פולו כחול נייבי — ₪149
        Product(
            id: "men-summer-polo-navy",
            collection: .minimal,
            gender: .men,
            category: .tees,
            silhouette: .polo,
            englishName: "ZQ Pique Polo Navy",
            hebrewTitle: "חולצת פולו כחול נייבי",
            garmentBlankModel: "SOL'S 11362",
            supplierStyleId: 810,
            priceNIS: 149,
            estimatedCostNIS: 66,
            colors: [.navy],
            fabricSummary: "100% כותנת פיקה סרוקה איכותית (210 גרם), צווארון ריב קלאסי ופלאקט כפתורים בגוון תואם.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "חולצת פולו קלאסית לגברים בגוון כחול נייבי עשיר, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. לוק מוקפד לימים חמים ולערב.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_men_polo_navy",
            sizesOverride: [.s, .m, .l, .xl, .xxl]
        ),

        // Men 6 — גופיית כותנה שחורה — ₪109
        Product(
            id: "men-summer-tank-black",
            collection: .street,
            gender: .men,
            category: .cropsAndTanks,
            silhouette: .ribTank,
            englishName: "ZQ Summer Cotton Tank Black",
            hebrewTitle: "גופיית כותנה שחורה",
            garmentBlankModel: "Cotton Heritage MC1790",
            supplierStyleId: 537,
            priceNIS: 109,
            estimatedCostNIS: 55,
            colors: [.black],
            fabricSummary: "100% כותנה סרוקה רכה ונושמת בגזרה ישרה ונקייה לקיץ.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "גופיית כותנה שחורה מינימליסטית לגברים, עם סמל ZQ קטן ועדין בצד שמאל של החזה. קלילה, נושמת ומדויקת לימי הקיץ החמים.",
            isFeatured: false,
            imageAssetOverride: "zq_summer_men_tank_black",
            sizesOverride: [.s, .m, .l, .xl, .xxl]
        ),

        // Men 7 — מכנסי שורט פליז אפור אבן — ₪149
        Product(
            id: "men-summer-shorts-stone",
            collection: .minimal,
            gender: .men,
            category: .bottoms,
            silhouette: .shorts,
            englishName: "ZQ Fleece Shorts Stone Grey",
            hebrewTitle: "מכנסי שורט פליז אפור אבן",
            garmentBlankModel: "Independent IND20SRT",
            supplierStyleId: 482,
            priceNIS: 149,
            estimatedCostNIS: 88,
            colors: [.heather],
            fabricSummary: "פליז כותנה איכותי בגזרה נוחה, מותן אלסטי עם שרוך תואם וכיסי צד עמוקים.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "מכנסי שורט בגוון אפור אבן לגברים, עם סמל ZQ קטן ומינימליסטי במכפלת השמאלית. שילוב מושלם של נוחות ומראה מסודר.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_men_shorts_stone",
            sizesOverride: [.s, .m, .l, .xl, .xxl]
        ),

        // Men 8 — מכנסי רשת קיץ שחורים — ₪149
        Product(
            id: "men-summer-mesh-shorts-black",
            collection: .street,
            gender: .men,
            category: .bottoms,
            silhouette: .shorts,
            englishName: "ZQ Summer Mesh Shorts Black",
            hebrewTitle: "מכנסי רשת קיץ שחורים",
            garmentBlankModel: "Recycled Mesh Shorts",
            supplierStyleId: 693,
            priceNIS: 149,
            estimatedCostNIS: 92,
            colors: [.black],
            fabricSummary: "בד רשת קליל, אוורירי ונושם עם מותן אלסטי, שרוך קשירה וכיסי צד.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש באוויר.",
            description: "מכנסי רשת שחורים קלילים לקיץ לגברים, עם סמל ZQ קטן ומינימליסטי במכפלת השמאלית. אידיאליים לים, לאימון ולרחוב.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_men_mesh_shorts_black",
            sizesOverride: [.s, .m, .l, .xl, .xxl]
        ),

        // Men 9 — כובע מצחייה אבן — ₪99
        Product(
            id: "men-summer-dad-hat-stone",
            collection: .minimal,
            gender: .men,
            category: .accessories,
            silhouette: .hat,
            englishName: "ZQ Classic Dad Hat Stone",
            hebrewTitle: "כובע מצחייה אבן",
            garmentBlankModel: "Yupoong 6245CM",
            supplierStyleId: 206,
            priceNIS: 99,
            estimatedCostNIS: 51,
            colors: [.stone],
            fabricSummary: "100% כותנת טוויל איכותית, מצחייה מעוגלת ורצועת התאמה אחורית עם אבזם.",
            careInstructions: "ניקוי נקודתי במטלית לחה, ייבוש בצל.",
            description: "כובע מצחייה קלאסי בגוון אבן לגברים, עם סמל ZQ קטן ועדין בחזית. משלים כל הופעת קיץ בטאץ׳ מינימליסטי.",
            isFeatured: false,
            imageAssetOverride: "zq_summer_men_dad_hat_stone",
            sizesOverride: [.oneSize]
        ),

        // Men 10 — כפכפי סלייד שחורים — ₪179
        Product(
            id: "men-summer-slides-black",
            collection: .street,
            gender: .men,
            category: .shoes,
            silhouette: .slides,
            englishName: "ZQ Men Slides Black",
            hebrewTitle: "כפכפי סלייד שחורים",
            garmentBlankModel: "ZQ Men Slides",
            supplierStyleId: 597,
            priceNIS: 179,
            estimatedCostNIS: 110,
            colors: [.black],
            fabricSummary: "סוליה ארגונומית קלילה ורכה, רצועה עליונה מרופדת בגימור מט אלגנטי.",
            careInstructions: "ניקוי במטלית לחה ומים פושרים.",
            description: "כפכפי סלייד שחורים לגברים בעיצוב נקי ומודרני, עם סמל ZQ קטן ומינימליסטי על הרצועה. נוחות מקסימלית לבריכה, לים וליומיום.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_men_slides_black"
        ),

        // Women 1 — ז׳קט רוח דוחה מים ירוק יער — ₪159
        Product(
            id: "women-summer-windbreaker-forest",
            collection: .minimal,
            gender: .women,
            category: .jackets,
            silhouette: .windbreaker,
            englishName: "ZQ Summer Windbreaker Forest Green",
            hebrewTitle: "ז׳קט רוח דוחה מים ירוק יער",
            garmentBlankModel: "SOL'S 32000",
            supplierStyleId: 661,
            priceNIS: 159,
            estimatedCostNIS: 69,
            colors: [.olive],
            fabricSummary: "בד ניילון קל משקל ודוחה מים, רוכסן קדמי מלא, צווארון גבוה וכיסי צד עם רוכסן.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש באוויר.",
            description: "ז׳קט רוח קליל לנשים בגוון ירוק יער עמוק, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. שכבה קלילה ואלגנטית לערבי קיץ.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_women_windbreaker_forest",
            sizesOverride: [.s, .m, .l, .xl, .xxl]
        ),

        // Women 2 — טי שירט קרופ עצם — ₪119
        Product(
            id: "women-summer-crop-tee-bone",
            collection: .minimal,
            gender: .women,
            category: .cropsAndTanks,
            silhouette: .cropTop,
            englishName: "ZQ Women Crop Tee Bone",
            hebrewTitle: "טי שירט קרופ עצם",
            garmentBlankModel: "AS Colour 4062",
            supplierStyleId: 636,
            priceNIS: 119,
            estimatedCostNIS: 47,
            colors: [.offwhite],
            fabricSummary: "100% כותנה סרוקה רכה בגזרת קרופ בוקסית ומחמיאה.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "טי שירט קרופ בגוון עצם חם לנשים, עם סמל ZQ קטן ועדין בצד שמאל של החזה. משתלבת בקלות עם בייקר שורט או מכנסיים בגזרה גבוהה.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_women_crop_tee_bone",
            sizesOverride: [.xs, .s, .m, .l, .xl]
        ),

        // Women 3 — גופיית ריב לבנה — ₪109
        Product(
            id: "women-summer-rib-tank-white",
            collection: .minimal,
            gender: .women,
            category: .cropsAndTanks,
            silhouette: .ribTank,
            englishName: "ZQ Women Micro-Rib Tank White",
            hebrewTitle: "גופיית ריב לבנה",
            garmentBlankModel: "Bella+Canvas 1012",
            supplierStyleId: 780,
            priceNIS: 109,
            estimatedCostNIS: 57,
            colors: [.white],
            fabricSummary: "בד מיקרו-ריב רך ואלסטי במיוחד בגזרה מחמיאה ומדויקת.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "גופיית ריב לבנה ונקייה לנשים, עם סמל ZQ קטן ועדין בצד שמאל של החזה. פריט בסיס יוקרתי ונושם לכל יום קיץ.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_women_rib_tank_white",
            sizesOverride: [.s, .m, .l, .xl]
        ),

        // Women 4 — טי שירט צמודה שחורה — ₪119
        Product(
            id: "women-summer-fitted-tee-black",
            collection: .minimal,
            gender: .women,
            category: .tees,
            silhouette: .tee,
            englishName: "ZQ Women Fitted Tee Black",
            hebrewTitle: "טי שירט צמודה שחורה",
            garmentBlankModel: "Stanley/Stella SATW002",
            supplierStyleId: 825,
            priceNIS: 119,
            estimatedCostNIS: 38,
            colors: [.black],
            fabricSummary: "100% כותנה אורגנית רכה ונושמת בגזרה נשית מדויקת וצווארון ריב עדין.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "טי שירט שחורה צמודה ומחמיאה לנשים, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. מראה נקי ואלגנטי מהבוקר ועד הערב.",
            isFeatured: false,
            imageAssetOverride: "zq_summer_women_fitted_tee_black",
            sizesOverride: [.s, .m, .l, .xl]
        ),

        // Women 5 — שמלת טי שירט אבן — ₪169
        Product(
            id: "women-summer-tee-dress-stone",
            collection: .minimal,
            gender: .women,
            category: .dresses,
            silhouette: .teeDress,
            englishName: "ZQ Women T-Shirt Dress Stone",
            hebrewTitle: "שמלת טי שירט אבן",
            garmentBlankModel: "Cotton T-Shirt Dress",
            supplierStyleId: 1476,
            priceNIS: 169,
            estimatedCostNIS: 77,
            colors: [.stone],
            fabricSummary: "95% כותנה, 5% אלסטן — בד כותנה איכותי ונעים עם נפילה רכה וגמישות עדינה.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "שמלת טי שירט קיצית בגוון אבן רגוע לנשים, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. לוק קליל ויוקרתי בפריט אחד.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_women_tee_dress_stone",
            sizesOverride: [.xs, .s, .m, .l, .xl]
        ),

        // Women 6 — חולצת פולו לבנה — ₪145
        Product(
            id: "women-summer-polo-white",
            collection: .minimal,
            gender: .women,
            category: .tees,
            silhouette: .polo,
            englishName: "ZQ Women Pique Polo White",
            hebrewTitle: "חולצת פולו לבנה",
            garmentBlankModel: "Gildan 64800L",
            supplierStyleId: 664,
            priceNIS: 145,
            estimatedCostNIS: 61,
            colors: [.white],
            fabricSummary: "כותנת פיקה איכותית בגזרה נשית מחמיאה, צווארון קלאסי ופלאקט כפתורים נקי.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "חולצת פולו לבנה קלאסית לנשים, עם סמל ZQ קטן ומינימליסטי בצד שמאל של החזה. אסתטיקת ריזורט נקייה ואלגנטית לקיץ.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_women_polo_white",
            sizesOverride: [.s, .m, .l, .xl]
        ),

        // Women 7 — בייקר שורט אבן — ₪149
        Product(
            id: "women-summer-biker-shorts-stone",
            collection: .minimal,
            gender: .women,
            category: .bottoms,
            silhouette: .bikerShorts,
            englishName: "ZQ Women Biker Shorts Stone",
            hebrewTitle: "בייקר שורט אבן",
            garmentBlankModel: "Biker Shorts",
            supplierStyleId: 507,
            priceNIS: 149,
            estimatedCostNIS: 89,
            colors: [.stone],
            fabricSummary: "בד אלסטי נעים ומעצב בגזרה גבוהה עם חגורת מותן רחבה ואחיזה מושלמת.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "מכנסי בייקר שורט בגוון אבן לנשים, עם סמל ZQ קטן ועדין במכפלת השמאלית. משלימים באופן מושלם את טי שירט הקרופ או גופיית הריב.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_women_biker_shorts_stone",
            sizesOverride: [.xs, .s, .m, .l, .xl]
        ),

        // Women 8 — כובע באקט נטורל — ₪99
        Product(
            id: "women-summer-bucket-hat-natural",
            collection: .minimal,
            gender: .women,
            category: .accessories,
            silhouette: .hat,
            englishName: "ZQ Women Bucket Hat Natural",
            hebrewTitle: "כובע באקט נטורל",
            garmentBlankModel: "Stanley/Stella STAU893",
            supplierStyleId: 1688,
            priceNIS: 99,
            estimatedCostNIS: 46,
            colors: [.stone],
            fabricSummary: "100% כותנה אורגנית איכותית בגימור טבעי ושוליים מעוגלים עם תיפורים עדינים.",
            careInstructions: "ניקוי נקודתי במטלית לחה, ייבוש בצל.",
            description: "כובע באקט מינימליסטי בגוון נטורל לנשים, עם סמל ZQ קטן ועדין בחזית. פריט קיץ שיקי לים, לעיר ולחופשות.",
            isFeatured: false,
            imageAssetOverride: "zq_summer_women_bucket_hat_natural",
            sizesOverride: [.oneSize]
        ),

        // Women 9 — כפכפי סלייד לבנים — ₪179
        Product(
            id: "women-summer-slides-white",
            collection: .minimal,
            gender: .women,
            category: .shoes,
            silhouette: .slides,
            englishName: "ZQ Women Slides White",
            hebrewTitle: "כפכפי סלייד לבנים",
            garmentBlankModel: "ZQ Women Slides",
            supplierStyleId: 598,
            priceNIS: 179,
            estimatedCostNIS: 110,
            colors: [.white],
            fabricSummary: "סוליה ארגונומית קלילה ורכה, רצועה עליונה מרופדת בגימור לבן נקי.",
            careInstructions: "ניקוי במטלית לחה ומים פושרים.",
            description: "כפכפי סלייד לבנים לנשים בקו נקי ומעודן, עם סמל ZQ קטן ומינימליסטי על הרצועה. אלגנטיות קלילה לכל יום קיץ.",
            isFeatured: true,
            imageAssetOverride: "zq_summer_women_slides_white"
        ),

        // Women 10 — כפכפי סלייד שחורים — ₪179
        Product(
            id: "women-summer-slides-black",
            collection: .minimal,
            gender: .women,
            category: .shoes,
            silhouette: .slides,
            englishName: "ZQ Women Slides Black",
            hebrewTitle: "כפכפי סלייד שחורים",
            garmentBlankModel: "ZQ Women Slides",
            supplierStyleId: 598,
            priceNIS: 179,
            estimatedCostNIS: 110,
            colors: [.black],
            fabricSummary: "סוליה ארגונומית קלילה ורכה, רצועה עליונה מרופדת בגימור שחור מט אלגנטי.",
            careInstructions: "ניקוי במטלית לחה ומים פושרים.",
            description: "כפכפי סלייד שחורים לנשים בעיצוב נקי ומינימליסטי, עם סמל ZQ קטן ועדין על הרצועה. נוחות וסטייל שקט מהחוף ועד העיר.",
            isFeatured: false,
            imageAssetOverride: "zq_summer_women_slides_black"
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
        case .cropTop:
            return [
                SizeMeasurement(size: .s, chestCm: "39", lengthCm: "43", shoulderCm: "35"),
                SizeMeasurement(size: .m, chestCm: "42", lengthCm: "45", shoulderCm: "37"),
                SizeMeasurement(size: .l, chestCm: "45", lengthCm: "47", shoulderCm: "39"),
                SizeMeasurement(size: .xl, chestCm: "49", lengthCm: "49", shoulderCm: "41"),
                SizeMeasurement(size: .xxl, chestCm: "53", lengthCm: "51", shoulderCm: "43")
            ]
        case .ribTank:
            return [
                SizeMeasurement(size: .s, chestCm: "37", lengthCm: "52", shoulderCm: "26"),
                SizeMeasurement(size: .m, chestCm: "40", lengthCm: "54", shoulderCm: "28"),
                SizeMeasurement(size: .l, chestCm: "43", lengthCm: "56", shoulderCm: "30"),
                SizeMeasurement(size: .xl, chestCm: "47", lengthCm: "58", shoulderCm: "32"),
                SizeMeasurement(size: .xxl, chestCm: "51", lengthCm: "60", shoulderCm: "34")
            ]
        case .croppedHoodie:
            return [
                SizeMeasurement(size: .s, chestCm: "53", lengthCm: "49", shoulderCm: "52"),
                SizeMeasurement(size: .m, chestCm: "56", lengthCm: "51", shoulderCm: "55"),
                SizeMeasurement(size: .l, chestCm: "59", lengthCm: "53", shoulderCm: "58"),
                SizeMeasurement(size: .xl, chestCm: "63", lengthCm: "55", shoulderCm: "61"),
                SizeMeasurement(size: .xxl, chestCm: "67", lengthCm: "57", shoulderCm: "64")
            ]
        case .croppedSweatshirt:
            return [
                SizeMeasurement(size: .s, chestCm: "52", lengthCm: "48", shoulderCm: "51"),
                SizeMeasurement(size: .m, chestCm: "55", lengthCm: "50", shoulderCm: "54"),
                SizeMeasurement(size: .l, chestCm: "58", lengthCm: "52", shoulderCm: "57"),
                SizeMeasurement(size: .xl, chestCm: "62", lengthCm: "54", shoulderCm: "60"),
                SizeMeasurement(size: .xxl, chestCm: "66", lengthCm: "56", shoulderCm: "63")
            ]
        case .leggings:
            return [
                SizeMeasurement(size: .s, chestCm: "64–70", lengthCm: "92", shoulderCm: "88–94"),
                SizeMeasurement(size: .m, chestCm: "70–76", lengthCm: "94", shoulderCm: "94–100"),
                SizeMeasurement(size: .l, chestCm: "76–83", lengthCm: "96", shoulderCm: "100–107"),
                SizeMeasurement(size: .xl, chestCm: "83–91", lengthCm: "98", shoulderCm: "107–115"),
                SizeMeasurement(size: .xxl, chestCm: "91–99", lengthCm: "100", shoulderCm: "115–123")
            ]
        case .joggers:
            return [
                SizeMeasurement(size: .s, chestCm: "66–72", lengthCm: "97", shoulderCm: "94–100"),
                SizeMeasurement(size: .m, chestCm: "72–78", lengthCm: "99", shoulderCm: "100–106"),
                SizeMeasurement(size: .l, chestCm: "78–85", lengthCm: "101", shoulderCm: "106–113"),
                SizeMeasurement(size: .xl, chestCm: "85–93", lengthCm: "103", shoulderCm: "113–121"),
                SizeMeasurement(size: .xxl, chestCm: "93–101", lengthCm: "105", shoulderCm: "121–129")
            ]
        case .sweatpants:
            return [
                SizeMeasurement(size: .s, chestCm: "70–76", lengthCm: "100", shoulderCm: "96–102"),
                SizeMeasurement(size: .m, chestCm: "76–82", lengthCm: "102", shoulderCm: "102–108"),
                SizeMeasurement(size: .l, chestCm: "82–89", lengthCm: "104", shoulderCm: "108–115"),
                SizeMeasurement(size: .xl, chestCm: "89–97", lengthCm: "106", shoulderCm: "115–123"),
                SizeMeasurement(size: .xxl, chestCm: "97–105", lengthCm: "108", shoulderCm: "123–131")
            ]
        case .cargo:
            return [
                SizeMeasurement(size: .s, chestCm: "74–78", lengthCm: "104", shoulderCm: "96–100"),
                SizeMeasurement(size: .m, chestCm: "80–84", lengthCm: "105", shoulderCm: "102–106"),
                SizeMeasurement(size: .l, chestCm: "86–90", lengthCm: "106", shoulderCm: "108–112"),
                SizeMeasurement(size: .xl, chestCm: "92–96", lengthCm: "107", shoulderCm: "114–118"),
                SizeMeasurement(size: .xxl, chestCm: "98–102", lengthCm: "108", shoulderCm: "120–124")
            ]
        case .chino:
            return [
                SizeMeasurement(size: .s, chestCm: "74–77", lengthCm: "102", shoulderCm: "94–98"),
                SizeMeasurement(size: .m, chestCm: "80–83", lengthCm: "103", shoulderCm: "100–104"),
                SizeMeasurement(size: .l, chestCm: "86–89", lengthCm: "104", shoulderCm: "106–110"),
                SizeMeasurement(size: .xl, chestCm: "92–95", lengthCm: "105", shoulderCm: "112–116"),
                SizeMeasurement(size: .xxl, chestCm: "98–101", lengthCm: "106", shoulderCm: "118–122")
            ]
        case .shorts:
            return [
                SizeMeasurement(size: .s, chestCm: "70–76", lengthCm: "50", shoulderCm: "98–104"),
                SizeMeasurement(size: .m, chestCm: "76–82", lengthCm: "51", shoulderCm: "104–110"),
                SizeMeasurement(size: .l, chestCm: "82–89", lengthCm: "52", shoulderCm: "110–117"),
                SizeMeasurement(size: .xl, chestCm: "89–97", lengthCm: "53", shoulderCm: "117–125"),
                SizeMeasurement(size: .xxl, chestCm: "97–105", lengthCm: "54", shoulderCm: "125–133")
            ]
        case .widePants:
            return [
                SizeMeasurement(size: .s, chestCm: "64–68", lengthCm: "104", shoulderCm: "92–96"),
                SizeMeasurement(size: .m, chestCm: "70–74", lengthCm: "105", shoulderCm: "98–102"),
                SizeMeasurement(size: .l, chestCm: "76–80", lengthCm: "106", shoulderCm: "104–108"),
                SizeMeasurement(size: .xl, chestCm: "83–87", lengthCm: "107", shoulderCm: "111–115"),
                SizeMeasurement(size: .xxl, chestCm: "90–94", lengthCm: "108", shoulderCm: "118–122")
            ]
        case .cropZipHoodie:
            return [
                SizeMeasurement(size: .s, chestCm: "52", lengthCm: "48", shoulderCm: "51"),
                SizeMeasurement(size: .m, chestCm: "55", lengthCm: "50", shoulderCm: "54"),
                SizeMeasurement(size: .l, chestCm: "58", lengthCm: "52", shoulderCm: "57"),
                SizeMeasurement(size: .xl, chestCm: "62", lengthCm: "54", shoulderCm: "60"),
                SizeMeasurement(size: .xxl, chestCm: "66", lengthCm: "56", shoulderCm: "63")
            ]
        case .washedCropTee:
            return [
                SizeMeasurement(size: .s, chestCm: "48", lengthCm: "45", shoulderCm: "45"),
                SizeMeasurement(size: .m, chestCm: "51", lengthCm: "47", shoulderCm: "48"),
                SizeMeasurement(size: .l, chestCm: "55", lengthCm: "49", shoulderCm: "51"),
                SizeMeasurement(size: .xl, chestCm: "59", lengthCm: "51", shoulderCm: "54"),
                SizeMeasurement(size: .xxl, chestCm: "63", lengthCm: "53", shoulderCm: "57")
            ]
        case .longSleeve:
            return [
                SizeMeasurement(size: .s, chestCm: "48", lengthCm: "68", shoulderCm: "43"),
                SizeMeasurement(size: .m, chestCm: "52", lengthCm: "71", shoulderCm: "47"),
                SizeMeasurement(size: .l, chestCm: "57", lengthCm: "73", shoulderCm: "51"),
                SizeMeasurement(size: .xl, chestCm: "62", lengthCm: "76", shoulderCm: "55"),
                SizeMeasurement(size: .xxl, chestCm: "67", lengthCm: "78", shoulderCm: "59")
            ]
        case .bikerShorts:
            return [
                SizeMeasurement(size: .s, chestCm: "62–68", lengthCm: "40", shoulderCm: "84–90"),
                SizeMeasurement(size: .m, chestCm: "68–74", lengthCm: "42", shoulderCm: "90–96"),
                SizeMeasurement(size: .l, chestCm: "74–81", lengthCm: "44", shoulderCm: "96–103"),
                SizeMeasurement(size: .xl, chestCm: "81–89", lengthCm: "46", shoulderCm: "103–111"),
                SizeMeasurement(size: .xxl, chestCm: "89–97", lengthCm: "48", shoulderCm: "111–119")
            ]
        case .longlineBra:
            return [
                SizeMeasurement(size: .s, chestCm: "34", lengthCm: "36", shoulderCm: "28"),
                SizeMeasurement(size: .m, chestCm: "37", lengthCm: "38", shoulderCm: "30"),
                SizeMeasurement(size: .l, chestCm: "40", lengthCm: "40", shoulderCm: "32"),
                SizeMeasurement(size: .xl, chestCm: "44", lengthCm: "42", shoulderCm: "34"),
                SizeMeasurement(size: .xxl, chestCm: "48", lengthCm: "44", shoulderCm: "36")
            ]
        case .teeDress:
            return [
                SizeMeasurement(size: .s, chestCm: "47", lengthCm: "92", shoulderCm: "40"),
                SizeMeasurement(size: .m, chestCm: "51", lengthCm: "94", shoulderCm: "43"),
                SizeMeasurement(size: .l, chestCm: "55", lengthCm: "96", shoulderCm: "46"),
                SizeMeasurement(size: .xl, chestCm: "60", lengthCm: "98", shoulderCm: "50"),
                SizeMeasurement(size: .xxl, chestCm: "65", lengthCm: "100", shoulderCm: "54")
            ]
        case .bodyconDress:
            return [
                SizeMeasurement(size: .s, chestCm: "40", lengthCm: "110", shoulderCm: "36"),
                SizeMeasurement(size: .m, chestCm: "43", lengthCm: "112", shoulderCm: "38"),
                SizeMeasurement(size: .l, chestCm: "47", lengthCm: "114", shoulderCm: "41"),
                SizeMeasurement(size: .xl, chestCm: "51", lengthCm: "116", shoulderCm: "44"),
                SizeMeasurement(size: .xxl, chestCm: "56", lengthCm: "118", shoulderCm: "48")
            ]
        case .skaterSkirt:
            return [
                SizeMeasurement(size: .s, chestCm: "62–68", lengthCm: "42", shoulderCm: "86–92"),
                SizeMeasurement(size: .m, chestCm: "68–74", lengthCm: "43", shoulderCm: "92–98"),
                SizeMeasurement(size: .l, chestCm: "74–81", lengthCm: "44", shoulderCm: "98–105"),
                SizeMeasurement(size: .xl, chestCm: "81–89", lengthCm: "45", shoulderCm: "105–113"),
                SizeMeasurement(size: .xxl, chestCm: "89–97", lengthCm: "46", shoulderCm: "113–121")
            ]
        case .bomber:
            return [
                SizeMeasurement(size: .s, chestCm: "56", lengthCm: "66", shoulderCm: "48"),
                SizeMeasurement(size: .m, chestCm: "59", lengthCm: "68", shoulderCm: "50"),
                SizeMeasurement(size: .l, chestCm: "62", lengthCm: "70", shoulderCm: "52"),
                SizeMeasurement(size: .xl, chestCm: "65", lengthCm: "72", shoulderCm: "54"),
                SizeMeasurement(size: .xxl, chestCm: "68", lengthCm: "74", shoulderCm: "56")
            ]
        case .windbreaker:
            return [
                SizeMeasurement(size: .s, chestCm: "55", lengthCm: "67", shoulderCm: "46"),
                SizeMeasurement(size: .m, chestCm: "58", lengthCm: "69", shoulderCm: "48"),
                SizeMeasurement(size: .l, chestCm: "61", lengthCm: "71", shoulderCm: "50"),
                SizeMeasurement(size: .xl, chestCm: "64", lengthCm: "73", shoulderCm: "52"),
                SizeMeasurement(size: .xxl, chestCm: "67", lengthCm: "75", shoulderCm: "54")
            ]
        case .polo:
            return [
                SizeMeasurement(size: .s, chestCm: "49", lengthCm: "69", shoulderCm: "43"),
                SizeMeasurement(size: .m, chestCm: "52", lengthCm: "71", shoulderCm: "45"),
                SizeMeasurement(size: .l, chestCm: "55", lengthCm: "73", shoulderCm: "47"),
                SizeMeasurement(size: .xl, chestCm: "58", lengthCm: "75", shoulderCm: "49"),
                SizeMeasurement(size: .xxl, chestCm: "61", lengthCm: "77", shoulderCm: "51")
            ]
        case .shoeLaceUp, .shoeAthletic, .shoeSlipOn, .slides, .hat:
            return []
        }
    }
}
