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
            printfulBlankModel: "Gildan 5000",
            printfulProductId: 438,
            priceNIS: 139,
            estimatedCostNIS: 73,
            colors: [.black, .offwhite, .stone, .olive, .washedCharcoal],
            fabricSummary: "100% כותנה סרוקה במשקל 180 גרם/מ״ר, עמידה בכביסות.",
            careInstructions: "כביסה הפוכה ב-30 מעלות. אין לייבש במייבש בחום גבוה.",
            description: "טי-שירט יומיומית בקו נקי עם לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה. יושבת בצורה מחמיאה ומדויקת לכל שעות היום.",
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
            printfulBlankModel: "Gildan 5000",
            printfulProductId: 438,
            priceNIS: 139,
            estimatedCostNIS: 73,
            colors: [.offwhite, .stone, .black, .navy, .washedCharcoal],
            fabricSummary: "100% כותנה איכותית 180 גרם/מ״ר, מגע יציב ונעים.",
            careInstructions: "כביסה עדינה ב-30 מעלות, ייבוש בצל.",
            description: "בסיס מלתחה נקי בקולקציית ZQ Minimal עם לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה — משתלבת בקלות עם ג׳ינס או בלייזר.",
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
            printfulBlankModel: "Bella+Canvas 3001",
            printfulProductId: 71,
            priceNIS: 159,
            estimatedCostNIS: 81,
            colors: [.stone, .offwhite, .black, .heather, .washedCharcoal],
            fabricSummary: "100% כותנת Airlume סרוקה וטוויה לטבעות, רכה ונושמת במיוחד.",
            careInstructions: "כביסה קרה ב-30 מעלות, הפוכה. גיהוץ עדין לא על ההדפס.",
            description: "חולצת הפרימיום של ZQ Minimal מבד רך וקליל שמתאים בדיוק לאקלים הישראלי, עם תפרים צדדיים לגזרה מדויקת. לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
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
            printfulBlankModel: "Bella+Canvas 3001",
            printfulProductId: 71,
            priceNIS: 159,
            estimatedCostNIS: 81,
            colors: [.navy, .black, .heather, .offwhite, .washedCharcoal],
            fabricSummary: "כותנת Airlume פרימיום 142 גרם/מ״ר, מגע חלק ונושם.",
            careInstructions: "כביסה הפוכה ב-30 מעלות, ללא הלבנה.",
            description: "חולצת טי קלה ונושמת לגברים עם לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה. נוחות מושלמת לימים חמים או כשכבת בסיס.",
            isFeatured: false
        ),

        // 3. Oversize Heavy Tee (Comfort Colors 1717) — ₪179
        Product(
            id: "street-boxy-heavy-tee",
            collection: .street,
            gender: .unisex,
            category: .oversize,
            silhouette: .oversize,
            englishName: "ZQ Street Boxy Heavy Tee",
            hebrewTitle: "חולצת אוברסייז כותנה כבדה",
            printfulBlankModel: "Comfort Colors 1717",
            printfulProductId: 586,
            priceNIS: 179,
            estimatedCostNIS: 93,
            colors: [.olive, .black, .stone, .offwhite, .washedCharcoal],
            fabricSummary: "100% כותנה כבדה 207 גרם/מ״ר בצביעת Garment-Dyed למראה עשיר.",
            careInstructions: "כביסה קרה עם צבעים דומים. ייבוש טבעי לשמירה על הגזרה.",
            description: "חולצת האוברסייז המובילה של ZQ Street — בד עבה ועמיד, צווארון מחוזק ונפילה משוחררת בסגנון רחוב עכשווי. לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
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
            printfulBlankModel: "Comfort Colors 1717",
            printfulProductId: 586,
            priceNIS: 179,
            estimatedCostNIS: 93,
            colors: [.stone, .offwhite, .olive, .black, .washedCharcoal],
            fabricSummary: "100% כותנה שטופה וכבדה 207 גרם/מ״ר בגימור רך וטבעי.",
            careInstructions: "כביסה קרה ב-30 מעלות, ללא מייבש.",
            description: "נפילה משוחררת ונקייה בצבעי אדמה רגועים — המראה האלגנטי-קז׳ואל של ZQ Minimal ליום שלם בעיר. לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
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
            printfulBlankModel: "Gildan 18000",
            printfulProductId: 145,
            priceNIS: 209,
            estimatedCostNIS: 122,
            colors: [.offwhite, .stone, .heather, .black, .washedCharcoal],
            fabricSummary: "50% כותנה, 50% פוליאסטר פליז רך 271 גרם/מ״ר עם ריב אלסטי.",
            careInstructions: "כביסה ב-30 מעלות הפוכה, ייבוש בשכיבה או תלייה בצל.",
            description: "סווטשירט רך ומחמם לערבים קרירים, בעיצוב נקי ללא כיסים בולטים ובגוונים רגועים. לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: false
        ),
        Product(
            id: "street-daily-fleece-crew",
            collection: .street,
            gender: .men,
            category: .sweatshirts,
            silhouette: .crewneck,
            englishName: "ZQ Street Daily Fleece Crew",
            hebrewTitle: "סווטשירט פליז ליומיום",
            printfulBlankModel: "Gildan 18000",
            printfulProductId: 145,
            priceNIS: 209,
            estimatedCostNIS: 122,
            colors: [.heather, .black, .navy, .olive, .washedCharcoal],
            fabricSummary: "תערובת כותנה ופליז עמידה בפני כדוריות, 271 גרם/מ״ר.",
            careInstructions: "כביסה קרה ב-30 מעלות, ללא הלבנה.",
            description: "סווטשירט יומיומי עמיד ונעים למגע, עם תפירה כפולה בכתפיים ובשרוולים למראה חד ומסודר. לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: false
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
            printfulBlankModel: "Gildan 18500",
            printfulProductId: 146,
            priceNIS: 229,
            estimatedCostNIS: 134,
            colors: [.black, .heather, .olive, .navy, .washedCharcoal],
            fabricSummary: "50% כותנה, 50% פוליאסטר פליז 271 גרם/מ״ר, כיס קנגורו וקפוצ׳ון כפול.",
            careInstructions: "כביסה הפוכה ב-30 מעלות, תלייה לייבוש.",
            description: "קפוצ׳ון הדגל של ZQ Street — חם, נוח ומעוצב עם לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה ובמחיר פטור ממכס.",
            isFeatured: true
        ),
        Product(
            id: "minimal-soft-silhouette-hoodie",
            collection: .minimal,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Minimal Soft Silhouette Hoodie",
            hebrewTitle: "קפוצ׳ון נקי ורך",
            printfulBlankModel: "Gildan 18500",
            printfulProductId: 146,
            priceNIS: 229,
            estimatedCostNIS: 134,
            colors: [.stone, .offwhite, .black, .heather, .washedCharcoal],
            fabricSummary: "פליז רך מוברש מבפנים 271 גרם/מ״ר, שרוכים תואמי צבע.",
            careInstructions: "כביסה עדינה ב-30 מעלות, הפוכה.",
            description: "קפוצ׳ון אלגנטי ומחבק בצבעי שמנת ואבן — מושלם ליום קז׳ואל מוקפד. לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: false
        ),

        // 6. Premium Hoodie (Cotton Heritage M2580) — ₪245
        Product(
            id: "street-atelier-heavy-hoodie",
            collection: .street,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Street Atelier Heavy Hoodie",
            hebrewTitle: "קפוצ׳ון כבד פרימיום",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 245,
            estimatedCostNIS: 151,
            colors: [.black, .olive, .stone, .navy, .washedCharcoal],
            fabricSummary: "100% פני כותנה סרוקה, פליז כבד 288 גרם/מ״ר בגזרה יוקרתית.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "הקפוצ׳ון האיכותי ביותר בקולקציה — בד עבה ומובנה עם קפוצ׳ון מעוצב היטב וגימור ברמת בוטיק. לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: true
        ),
        Product(
            id: "minimal-signature-fleece-hoodie",
            collection: .minimal,
            gender: .women,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Minimal Signature Fleece Hoodie",
            hebrewTitle: "קפוצ׳ון פרימיום בגימור קטיפתי",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 245,
            estimatedCostNIS: 151,
            colors: [.offwhite, .stone, .navy, .black, .washedCharcoal],
            fabricSummary: "פני 100% כותנה סרוקה רכה, פליז 288 גרם/מ״ר מבפנים.",
            careInstructions: "כביסה קרה עדינה, אין להשתמש במייבש חם.",
            description: "קפוצ׳ון החתימה של ZQ Minimal — מרקם קטיפתי מבפנים, צורה נקייה מבחוץ ונשאר מתחת לרף הפטור ממכס בישראל. לוגו ZQ קטן ברקמה בולטת (3D Embroidery) בצד שמאל של החזה.",
            isFeatured: false
        ),

        // Graphic Edition 01 — ₪239
        Product(
            id: "graphic-wing",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Winged Statue Hoodie",
            hebrewTitle: "קפוצ׳ון פסל מכונף וקשת",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 239,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״פסל מכונף וקשת״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: true,
            backArtworkAssetName: "graphic_01_wing"
        ),

        // Graphic Edition 02 — ₪239
        Product(
            id: "graphic-wave",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Japanese Wave Hoodie",
            hebrewTitle: "קפוצ׳ון גל יפני בתחריט דיו",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 239,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״גל יפני בתחריט דיו״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: true,
            backArtworkAssetName: "graphic_02_wave"
        ),

        // Graphic Edition 03 — ₪239
        Product(
            id: "graphic-eagle",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Roman Eagle Hoodie",
            hebrewTitle: "קפוצ׳ון נשר רומאי",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 239,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״נשר רומאי״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_03_eagle"
        ),

        // Graphic Edition 04 — ₪245
        Product(
            id: "graphic-atlas",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Atlas Hoodie",
            hebrewTitle: "קפוצ׳ון אטלס והגלובוס השמימי",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 245,
            estimatedCostNIS: 160,
            colors: [.black, .washedCharcoal, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״אטלס והגלובוס השמימי״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: true,
            backArtworkAssetName: "graphic_04_atlas"
        ),

        // Graphic Edition 05 — ₪239
        Product(
            id: "graphic-ronin",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Ronin Hoodie",
            hebrewTitle: "קפוצ׳ון סמוראי מול ירח מלא",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 239,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״סמוראי מול ירח מלא״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_05_ronin"
        ),

        // Graphic Edition 06 — ₪245
        Product(
            id: "graphic-kintsugi",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Kintsugi Hoodie",
            hebrewTitle: "קפוצ׳ון פסל שיש קינטסוגי",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 245,
            estimatedCostNIS: 160,
            colors: [.black, .washedCharcoal, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״פסל שיש קינטסוגי״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_06_kintsugi"
        ),

        // Graphic Edition 07 — ₪239
        Product(
            id: "graphic-rosette",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Rose Window Hoodie",
            hebrewTitle: "קפוצ׳ון חלון רוזטה גותי",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 239,
            estimatedCostNIS: 160,
            colors: [.offwhite, .black, .washedCharcoal, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״חלון רוזטה גותי״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_07_rosette"
        ),

        // Graphic Edition 08 — ₪239
        Product(
            id: "graphic-lion",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Lion Hoodie",
            hebrewTitle: "קפוצ׳ון ראש אריה גיאומטרי",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 239,
            estimatedCostNIS: 160,
            colors: [.olive, .black, .washedCharcoal, .offwhite],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״ראש אריה גיאומטרי״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_08_lion"
        ),

        // Graphic Edition 09 — ₪245
        Product(
            id: "graphic-astrolabe",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Celestial Compass Hoodie",
            hebrewTitle: "קפוצ׳ון מצפן שמימי ומופעי ירח",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 245,
            estimatedCostNIS: 160,
            colors: [.navy, .black, .washedCharcoal, .offwhite],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״מצפן שמימי ומופעי ירח״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_09_astrolabe"
        ),

        // Graphic Edition 10 — ₪239
        Product(
            id: "graphic-hands",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Classical Hands Hoodie",
            hebrewTitle: "קפוצ׳ון ידיים קלאסיות במסגרת",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 239,
            estimatedCostNIS: 160,
            colors: [.washedCharcoal, .black, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״ידיים קלאסיות במסגרת״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_10_hands"
        ),

        // Graphic Edition 11 — ₪239
        Product(
            id: "graphic-koi",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Twin Koi Hoodie",
            hebrewTitle: "קפוצ׳ון שני דגי קוי במעגל",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 239,
            estimatedCostNIS: 160,
            colors: [.stone, .black, .washedCharcoal, .offwhite],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״שני דגי קוי במעגל״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_11_koi"
        ),

        // Graphic Edition 12 — ₪245
        Product(
            id: "graphic-phoenix",
            collection: .graphic,
            gender: .unisex,
            category: .hoodies,
            silhouette: .hoodie,
            englishName: "ZQ Graphic Phoenix Hoodie",
            hebrewTitle: "קפוצ׳ון עוף החול פרוש כנפיים",
            printfulBlankModel: "Cotton Heritage M2580",
            printfulProductId: 380,
            priceNIS: 245,
            estimatedCostNIS: 160,
            colors: [.black, .washedCharcoal, .offwhite, .stone],
            fabricSummary: "פני 100% כותנה סרוקה, פליז כבד 288 גרם/מ״ר, גזרה מרווחת.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל, לא לגהץ על ההדפס.",
            description: "קפוצ׳ון ZQ Graphic Edition עם איור ״עוף החול פרוש כנפיים״ על הגב. רקמת ZQ בולטת בחזה שמאל + הדפס DTG פרימיום בגב על פליז כבד. נשאר מתחת לרף הפטור ממכס בישראל.",
            isFeatured: false,
            backArtworkAssetName: "graphic_12_phoenix"
        ),

        // MARK: - Pants Lineup (מכנסיים)

        Product(
            id: "pants-heavy-sweatpants",
            collection: .street,
            gender: .unisex,
            category: .bottoms,
            silhouette: .sweatpants,
            englishName: "ZQ Street Heavyweight Oversized Sweatpants",
            hebrewTitle: "מכנסי טרנינג כבדים אוברסייז",
            printfulBlankModel: "",
            printfulProductId: 0,
            priceNIS: 229,
            estimatedCostNIS: 140,
            colors: [.black, .heather, .washedCharcoal, .stone],
            fabricSummary: "פליז כותנה כבד 380 גרם/מ״ר, מותן אלסטי רחב עם שרוך טונאלי וכיסי צד.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "מכנסי טרנינג כבדים מקולקציית ZQ Street בגזרת אוברסייז מרווחת, עם רקמת ZQ עדינה ובולטת בירך שמאל. משתלבים עם קפוצ׳וני ZQ Street.",
            isFeatured: true
        ),

        Product(
            id: "pants-minimal-cargo",
            collection: .street,
            gender: .men,
            category: .bottoms,
            silhouette: .cargo,
            englishName: "ZQ Street Minimalist Cargo Pants",
            hebrewTitle: "מכנסי קרגו מינימליסטיים",
            printfulBlankModel: "",
            printfulProductId: 0,
            priceNIS: 245,
            estimatedCostNIS: 150,
            colors: [.black, .olive, .stone, .washedCharcoal],
            fabricSummary: "טוויל כותנה עמיד ונושם 260 גרם/מ״ר, כיסי קרגו נקיים עם דש ושוליים מתכווננים.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל, גיהוץ בחום נמוך.",
            description: "מכנסי קרגו לגברים בקווים נקיים ומינימליסטיים, גזרה ישרה ונוחה, עם רקמת ZQ כסופה קטנה בירך שמאל.",
            isFeatured: false
        ),

        Product(
            id: "pants-elegant-chino",
            collection: .minimal,
            gender: .men,
            category: .bottoms,
            silhouette: .chino,
            englishName: "ZQ Minimal Elegant Chino Pants",
            hebrewTitle: "מכנסי צ׳ינו אלגנטיים",
            printfulBlankModel: "",
            printfulProductId: 0,
            priceNIS: 239,
            estimatedCostNIS: 145,
            colors: [.stone, .black, .navy, .olive],
            fabricSummary: "כותנת צ׳ינו מחויטת ורכה 250 גרם/מ״ר עם מעט אלסטן לנוחות תנועה.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל, גיהוץ בחום בינוני.",
            description: "מכנסי צ׳ינו אלגנטיים לגברים מקולקציית ZQ Minimal בגזרה ישרה ומחויטת, עם רקמת ZQ טונאלית עדינה בירך שמאל.",
            isFeatured: false
        ),

        Product(
            id: "pants-heavy-shorts",
            collection: .street,
            gender: .unisex,
            category: .bottoms,
            silhouette: .shorts,
            englishName: "ZQ Street Heavyweight Cotton Shorts",
            hebrewTitle: "מכנסי שורט כותנה כבדה",
            printfulBlankModel: "",
            printfulProductId: 0,
            priceNIS: 169,
            estimatedCostNIS: 98,
            colors: [.black, .heather, .washedCharcoal, .olive],
            fabricSummary: "ג׳רסי כותנה כבד 320 גרם/מ״ר, מותן אלסטי עם שרוך וכיסי צד.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "מכנסי שורט מכותנה כבדה באורך ברך, גזרה מרווחת ונקייה, עם רקמת ZQ עדינה בירך שמאל.",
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
            printfulBlankModel: "",
            printfulProductId: 0,
            priceNIS: 229,
            estimatedCostNIS: 138,
            colors: [.stone, .black, .offwhite, .navy],
            fabricSummary: "בד מחויט נופל באלגנטיות 240 גרם/מ״ר, מותן גבוה עם סגירה נסתרת וקפל קדמי.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל, גיהוץ בחום נמוך.",
            description: "מכנסיים רחבים אלגנטיים לנשים מקולקציית ZQ Minimal, גזרה גבוהה שמאריכה את הצללית, עם רקמת ZQ טונאלית עדינה בירך שמאל.",
            isFeatured: true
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
            printfulBlankModel: "Women's Ribbed Crop Top",
            printfulProductId: 0,
            priceNIS: 139,
            estimatedCostNIS: 78,
            colors: [.offwhite, .black, .stone, .olive],
            fabricSummary: "95% כותנה סרוקה, 5% אלסטן, סריגת ריב עדינה ונושמת 230 גרם/מ״ר.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל לשמירה על הגמישות.",
            description: "קרופ-טופ ריב נשי בגזרה צמודה ומחמיאה מקולקציית ZQ Minimal, עם רקמת ZQ עדינה ובולטת בחזה שמאל. מושלם לבד או מתחת לג׳קט.",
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
            printfulBlankModel: "Women's Fitted Rib Tank",
            printfulProductId: 0,
            priceNIS: 129,
            estimatedCostNIS: 72,
            colors: [.offwhite, .black, .stone, .navy],
            fabricSummary: "95% כותנה רכה, 5% אלסטן, סריגת ריב אלסטית איכותית שאינה שקופה.",
            careInstructions: "כביסה קרה ב-30 מעלות, ייבוש בצל.",
            description: "גופיית ריב מינימליסטית בגזרה נשית מחמיאה עם מפתח עגול נקי וכתפיות רחבות. מעוטרת ברקמת ZQ טונאלית קטנה בצד החזה.",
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
            printfulBlankModel: "Women's Heavyweight Cropped Hoodie",
            printfulProductId: 0,
            priceNIS: 219,
            estimatedCostNIS: 138,
            colors: [.washedCharcoal, .offwhite, .black, .stone],
            fabricSummary: "פליז כבד ורך 320 גרם/מ״ר, 80% כותנה סרוקה 20% פוליאסטר, גזרה בוקסית קרופ.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "קפוצ׳ון קרופ פרימיום לנשים מקולקציית ZQ Street עם כובע מבני ללא שרוכים, כתף נופלת ורקמת ZQ כסופה בולטת בחזה שמאל.",
            isFeatured: true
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
            printfulBlankModel: "Women's Cropped Crewneck Sweatshirt",
            printfulProductId: 0,
            priceNIS: 199,
            estimatedCostNIS: 124,
            colors: [.stone, .offwhite, .black, .heather],
            fabricSummary: "פליז כותנה מוברש ורך 300 גרם/מ״ר, שולי ריב אלסטיים במותן ובשרוולים.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "סווטשירט קרופ רך ואלגנטי לנשים בגזרה נשית מאוזנת שמחמיאה למותן גבוה, עם רקמת ZQ עדינה בצד החזה.",
            isFeatured: false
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
            printfulBlankModel: "Women's High-Waisted Sculpting Leggings",
            printfulProductId: 0,
            priceNIS: 189,
            estimatedCostNIS: 112,
            colors: [.black, .olive, .navy, .washedCharcoal],
            fabricSummary: "בד אינטרלוק מט מעצב 270 גרם/מ״ר, 78% ניילון מיקרופייבר 22% אלסטן, אטום לחלוטין.",
            careInstructions: "כביסה קרה ב-30 מעלות ללא מרכך, ייבוש בצל.",
            description: "טייץ גבוה מעצב בגימור מט יוקרתי עם חגורת מותן רחבה ותומכת שיושבת בצורה מושלמת ליומיום ולסטודיו. כולל רקמת ZQ קטנה בירך שמאל.",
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
            printfulBlankModel: "Women's Heavyweight Fleece Joggers",
            printfulProductId: 0,
            priceNIS: 219,
            estimatedCostNIS: 135,
            colors: [.heather, .black, .stone, .washedCharcoal],
            fabricSummary: "פליז כותנה כבד 310 גרם/מ״ר, מותן גבוה אלסטי עם שרוך טונאלי וכיסי צד עמוקים.",
            careInstructions: "כביסה קרה הפוכה ב-30 מעלות, ייבוש בצל.",
            description: "מכנסי טרנינג פרימיום בגזרה נשית מרווחת עם מותן גבוה וגימור גומי מדויק בקרסול. משתלבים מושלם עם קפוצ׳ון הקרופ של ZQ Street.",
            isFeatured: false
        ),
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
        }
    }
}
