import SwiftUI

/// In-app Hebrew accessibility settings (נגישות), persisted with @AppStorage
struct AccessibilitySettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage(AccessibilityKeys.textSize) private var textSizeRaw: String = AccessibilityTextSize.regular.rawValue
    @AppStorage(AccessibilityKeys.highContrast) private var highContrast: Bool = false
    @AppStorage(AccessibilityKeys.reduceMotion) private var reduceMotion: Bool = false

    private var textSize: AccessibilityTextSize {
        AccessibilityTextSize(rawValue: textSizeRaw) ?? .regular
    }

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    sectionCard(title: "הגדלת טקסט", icon: "textformat.size") {
                        HStack(spacing: 8) {
                            ForEach(AccessibilityTextSize.allCases) { size in
                                Button {
                                    textSizeRaw = size.rawValue
                                } label: {
                                    Text(size.title)
                                        .zqFont(size: 15, weight: textSize == size ? .bold : .regular)
                                        .foregroundStyle(textSize == size ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 11)
                                        .background(
                                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                                .fill(textSize == size ? EditorialTheme.charcoal : EditorialTheme.stoneSurface)
                                        )
                                        .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                                }
                                .buttonStyle(.plain)
                                .accessibilityLabel("גודל טקסט \(size.title)")
                                .accessibilityAddTraits(textSize == size ? [.isSelected, .isButton] : .isButton)
                            }
                        }
                        Text("דוגמה: כך ייראה הטקסט באפליקציה")
                            .zqFont(size: 14)
                            .zqSecondaryText()
                    }

                    sectionCard(title: "תצוגה ותנועה", icon: "circle.lefthalf.filled") {
                        Toggle(isOn: $highContrast) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("ניגודיות גבוהה")
                                    .zqFont(size: 15, weight: .semibold)
                                    .foregroundStyle(EditorialTheme.charcoal)
                                Text("טקסט כהה יותר ומסגרות וכפתורים מודגשים")
                                    .zqFont(size: 12)
                                    .zqSecondaryText()
                            }
                        }
                        .tint(EditorialTheme.charcoal)
                        .accessibilityLabel("ניגודיות גבוהה")
                        .accessibilityHint("מגביר את הניגודיות של טקסט, מסגרות וכפתורים")

                        Divider()

                        Toggle(isOn: $reduceMotion) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("הפחתת תנועה")
                                    .zqFont(size: 15, weight: .semibold)
                                    .foregroundStyle(EditorialTheme.charcoal)
                                Text("מבטל אנימציות ומעברים באפליקציה")
                                    .zqFont(size: 12)
                                    .zqSecondaryText()
                            }
                        }
                        .tint(EditorialTheme.charcoal)
                        .accessibilityLabel("הפחתת תנועה")
                        .accessibilityHint("מבטל אנימציות באפליקציה")
                    }

                    VStack(spacing: 10) {
                        NavigationLink {
                            LegalDocumentView(document: .accessibilityStatement)
                        } label: {
                            legalRow(title: "הצהרת נגישות", icon: "doc.text")
                        }
                        .accessibilityHint("פותח את הצהרת הנגישות של ZQ")

                        Button {
                            textSizeRaw = AccessibilityTextSize.regular.rawValue
                            highContrast = false
                            reduceMotion = false
                        } label: {
                            Text("איפוס הגדרות נגישות")
                                .zqFont(size: 15, weight: .semibold)
                                .foregroundStyle(EditorialTheme.charcoal)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 13)
                                .background(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .stroke(highContrast ? EditorialTheme.charcoal : EditorialTheme.sand, lineWidth: 1.5)
                                )
                                .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("איפוס הגדרות נגישות")
                        .accessibilityHint("מחזיר את גודל הטקסט, הניגודיות והתנועה לברירת המחדל")
                    }
                }
                .padding(16)
            }
            .background(EditorialTheme.alabaster.ignoresSafeArea())
            .navigationTitle("נגישות")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("סגירה") { dismiss() }
                        .accessibilityLabel("סגירת הגדרות הנגישות")
                }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .environment(\.locale, Locale(identifier: "he_IL"))
    }

    private func sectionCard<Content: View>(title: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                    .zqFont(size: 16, weight: .semibold)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityHidden(true)
                Text(title)
                    .zqEditorialTitle(19)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityAddTraits(.isHeader)
            }
            content()
        }
        .padding(14)
        .editorialCard(cornerRadius: 14)
    }

    private func legalRow(title: String, icon: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .zqFont(size: 15)
                .foregroundStyle(EditorialTheme.charcoal)
                .accessibilityHidden(true)
            Text(title)
                .zqFont(size: 15, weight: .semibold)
                .foregroundStyle(EditorialTheme.charcoal)
            Spacer()
            Image(systemName: "chevron.left")
                .zqFont(size: 12, weight: .semibold)
                .zqSecondaryText()
                .accessibilityHidden(true)
        }
        .padding(14)
        .editorialCard(cornerRadius: 12)
        .contentShape(Rectangle())
    }
}

// MARK: - Legal / info documents

enum LegalDocument: String, CaseIterable, Identifiable {
    case terms
    case cancellation
    case shippingReturns
    case accessibilityStatement
    case privacy

    var id: String { rawValue }

    var title: String {
        switch self {
        case .terms: return "תקנון ותנאי שימוש"
        case .cancellation: return "ביטול עסקה"
        case .shippingReturns: return "משלוחים והחזרות"
        case .accessibilityStatement: return "הצהרת נגישות"
        case .privacy: return "מדיניות פרטיות"
        }
    }

    var icon: String {
        switch self {
        case .terms: return "doc.plaintext"
        case .cancellation: return "arrow.uturn.backward.circle"
        case .shippingReturns: return "shippingbox"
        case .accessibilityStatement: return "accessibility"
        case .privacy: return "lock.shield"
        }
    }

    var sections: [(String, String)] {
        switch self {
        case .terms:
            return [
                ("1. כללי", "ברוכים הבאים ל־ZQ. השימוש באפליקציה והזמנת פריטים כפופים לתקנון זה. ביצוע הזמנה מהווה הסכמה לתנאים אלה, למדיניות הפרטיות ולמדיניות ביטול העסקה.\nZQ הוא מותג אופנה ישראלי הפועל כעוסק פטור. המחירים מוצגים בשקלים חדשים (₪) והם סופיים."),
                ("2. השימוש באפליקציה", "האפליקציה מיועדת לגלישה ולרכישת פריטי אופנה לגברים ולנשים, במחלקות נפרדות. יש למסור פרטים נכונים ומלאים בעת ההזמנה. אין לעשות באפליקציה שימוש שאינו חוקי או שימוש הפוגע בפעילותה התקינה."),
                ("3. הזמנה", "הזמנה מתבצעת בבחירת פריט, צבע ומידה, הוספה לסל והשלמת פרטי המשלוח. לאחר שליחת ההזמנה יוצג מספר הזמנה. יש לשמור את המספר לצורך מעקב, בירור או ביטול.\nZQ רשאית שלא לאשר הזמנה במקרה של טעות מהותית במחיר או בתיאור הפריט, חוסר זמינות, או פרטי קשר שאינם מאפשרים את השלמת ההזמנה. במקרה כזה תימסר הודעה ללקוח, ואם בוצע חיוב הוא יושב בהתאם לדין."),
                ("4. מחירים ותשלום", "כל המחירים נקובים בש״ח וסופיים. עלות המשלוח מוצגת בנפרד לפני אישור ההזמנה: ₪39 להזמנה של פריט אחד או שניים, וחינם בהזמנה של 3 פריטים ומעלה.\nהתשלום מתבצע בעמוד תשלום מאובטח, בכרטיס אשראי או באמצעי התשלום המוצעים שם. פרטי כרטיס האשראי מעובדים על ידי ספק התשלום ואינם נשמרים אצל ZQ. ההזמנה נחשבת מאושרת לאחר השלמת התשלום."),
                ("5. משלוח וזמני אספקה", "המשלוח מיועד לכתובות בישראל בלבד. יש למסור כתובת מלאה ומדויקת, כולל עיר ומיקוד. עיכוב שנגרם מפרטים חסרים או שגויים אינו באחריות ZQ.\nזמן האספקה יימסר עם אישור ההזמנה ויופיע, ככל האפשר, במעקב ההזמנה. אנו פועלים למסירת ההזמנה בתוך זמן סביר ובהתאם להוראות חוק הגנת הצרכן. אם צפוי עיכוב מהותי, נעדכן את הלקוח בפרטי הקשר שנמסרו בהזמנה."),
                ("6. ביטול עסקה, החזרות והחלפות", "ניתן לבטל עסקה בהתאם לחוק הגנת הצרכן ולתקנות ביטול עסקה. בעסקת מכר מרחוק ניתן לבטל בתוך 14 יום ממועד קבלת המוצר, בתנאי שהפריט לא נלבש, נשמר במצב חדש ועם התוויות והאריזה המקורית.\nדמי הביטול לא יעלו על 5% ממחיר העסקה או על 100 ₪, לפי הנמוך מביניהם. לקוחות שהם אזרח ותיק, אדם עם מוגבלות או עולה חדש זכאים לתקופת ביטול מוארכת של ארבעה חודשים, בהתאם לדין.\nפריטים שאינם ניתנים להחזרה מטעמי היגיינה, כגון פריטי הלבשה תחתונה שנפתחו או נלבשו, יוחרגו אלא אם התקבלה טעות או פגם."),
                ("7. קניין רוחני", "שם המותג ZQ, הלוגו, הצילומים, הטקסטים, העיצוב והתכנים הם קניינה של ZQ או של מי שהתיר לה להשתמש בהם. אין להעתיק, להפיץ, לפרסם או לעשות בהם שימוש מסחרי בלי אישור מראש ובכתב."),
                ("8. פרטיות", "בעת הזמנה נשמרים פרטי המשלוח והקשר שנמסרו, לצורך עיבוד ההזמנה, התשלום, המשלוח והשירות. הפרטים לא יימסרו לצד שלישי אלא לצורך השלמת ההזמנה או אם הדין מחייב זאת."),
                ("9. אחריות", "תיאורי הפריטים והצילומים נועדו להציג את המוצר באופן נאמן. ייתכנו הבדלי גוון קלים בין המסך לבין הפריט בפועל. אם התקבל פריט פגום או שונה מההזמנה, יש לפנות לשירות הלקוחות עם מספר ההזמנה, ונפעל לתיקון בהתאם לדין."),
                ("10. שירות לקוחות", "לשאלות על הזמנה, משלוח, ביטול או נגישות אפשר לפנות באינסטגרם הרשמי של ZQ: @zq.wear.il. בפנייה יש לציין את מספר ההזמנה, אם קיים."),
                ("11. דין וסמכות שיפוט", "על תקנון זה ועל כל רכישה יחול הדין הישראלי. סמכות השיפוט נתונה לבתי המשפט המוסמכים בישראל."),
                ("12. עדכון התקנון", "ZQ רשאית לעדכן תקנון זה מעת לעת. הנוסח המחייב הוא הנוסח המופיע במועד ההזמנה.")
            ]
        case .cancellation:
            return [
                ("הזכות לבטל עסקה", "בעסקת מכר מרחוק ניתן לבקש ביטול, החזרה או החלפה בתוך 14 יום ממועד קבלת ההזמנה, בתנאי שהפריט לא נלבש, נשמר במצב חדש ועם התוויות והאריזה המקורית."),
                ("תקופה מוארכת", "לקוחות שהם אזרח ותיק, אדם עם מוגבלות או עולה חדש זכאים לתקופת ביטול של ארבעה חודשים ממועד קבלת ההזמנה, בהתאם לחוק הגנת הצרכן. ייתכן שתידרש הצגת תעודה המעידה על הזכאות."),
                ("דמי ביטול", "דמי הביטול לא יעלו על 5% ממחיר העסקה או על 100 ₪, לפי הנמוך מביניהם. אם הביטול נובע מפגם, מאי־התאמה או מהפרה של תנאי העסקה, לא ייגבו דמי ביטול."),
                ("החריגים", "פריטי הלבשה תחתונה ופריטים שנלבשו או ניזוקו אינם ניתנים להחזרה מטעמי היגיינה, אלא אם התקבלה טעות או פגם."),
                ("החזר כספי", "ההחזר הכספי יבוצע לאמצעי התשלום שבו בוצעה העסקה, בתוך התקופה הקבועה בחוק, בניכוי דמי ביטול אם חלים."),
                ("איך מגישים בקשה", "אפשר להגיש בקשת החזרה או החלפת מידה בטופס ״החזרה והחלפת מידה״ באפליקציה, או לפנות לביטול באינסטגרם הרשמי של ZQ: @zq.wear.il, או בפרטי הקשר שנמסרו באישור ההזמנה. יש לציין את מספר ההזמנה ואת פרטי הפריט. נחזור אליכם עם הנחיות ההמשך.")
            ]
        case .shippingReturns:
            return [
                ("משלוח", "המשלוח מיועד לכתובות בישראל. העלות היא ₪39 להזמנה של פריט אחד או שניים, וחינם בהזמנה של 3 פריטים ומעלה. זמן האספקה עד 15 ימים. לאחר יציאת ההזמנה למשלוח יופיע מספר מעקב במעקב ההזמנה, כשהוא זמין."),
                ("החזרות", "ניתן לבקש החזרה או החלפה בהתאם למדיניות ביטול העסקה: בתוך 14 יום מקבלת ההזמנה (או ארבעה חודשים לאזרח ותיק, אדם עם מוגבלות או עולה חדש), כשהפריט במצב חדש ועם התוויות.")
            ]
        case .accessibilityStatement:
            return [
                ("המחויבות שלנו", "ZQ רואה חשיבות במתן שירות שוויוני ונגיש לכלל הלקוחות, לרבות אנשים עם מוגבלות. אנו פועלים כדי שהאפליקציה תהיה נוחה לשימוש, ברורה וקריאה, בהתאם לעקרונות תקן ישראלי 5568 ולהנחיות WCAG 2.1 ברמה AA, ככל שהדבר ניתן.\nZQ הוא מותג אופנה ישראלי הפועל כעוסק פטור. המחירים מוצגים בש״ח והם סופיים."),
                ("התאמות באפליקציה", "• תפריט נגישות (כפתור ״נגישות״ בראש המסכים) עם הגדלת טקסט בשלוש רמות: רגיל, גדול וגדול מאוד.\n• מצב ניגודיות גבוהה, שמכהה טקסט משני ומדגיש מסגרות וכפתורים.\n• אפשרות להפחתת תנועה, שמבטלת אנימציות.\n• כפתור איפוס להגדרות הנגישות.\n• תמיכה ב־VoiceOver: תוויות והסברים בעברית לכפתורי הניווט, לכרטיסי המוצר, לבחירת צבע ומידה, לסל ולתהליך התשלום.\n• ממשק מלא בעברית ובכיוון ימין לשמאל.\n• הפרדה ברורה בין מחלקת גברים למחלקת נשים ובין קולקציית קיץ לקולקציית חורף."),
                ("מגבלות ידועות", "ייתכן שעמוד התשלום המאובטח, המופעל על ידי ספק התשלום, אינו בשליטתנו המלאה. אם נתקלתם בקושי, נשמח לסייע בהשלמת הפעולה."),
                ("פנייה בנושא נגישות", "לבקשת התאמה, לסיוע בגלישה או בהזמנה, או לדיווח על תקלת נגישות, אפשר לפנות לשירות הלקוחות של ZQ באינסטגרם הרשמי: @zq.wear.il. נשתדל להשיב בהקדם ולתת מענה ענייני. בפנייה מומלץ לציין את המסך שבו נתקלתם בקושי ואת הפעולה שניסיתם לבצע."),
                ("עדכון אחרון", "דצמבר 2026")
            ]
        case .privacy:
            return [
                ("איזה מידע נאסף", "בעת הזמנה נאספים השם, הכתובת, האימייל והטלפון שנמסרו, ופרטי ההזמנה. סל הקניות והמועדפים נשמרים במכשיר."),
                ("שימוש במידע", "המידע משמש לעיבוד ההזמנה, התשלום, המשלוח, מעקב ההזמנה ושירות הלקוחות. פרטי התשלום מעובדים בעמוד תשלום מאובטח של ספק התשלום."),
                ("מסירת מידע", "המידע לא יימסר לצד שלישי אלא לצורך השלמת ההזמנה והמשלוח, או אם הדין מחייב זאת."),
                ("פניות בנושא פרטיות", "לבקשות עיון, תיקון או מחיקה של מידע אפשר לפנות באינסטגרם הרשמי של ZQ: @zq.wear.il.")
            ]
        }
    }
}

struct LegalDocumentView: View {
    let document: LegalDocument

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                Text(document.title)
                    .zqEditorialTitle(24)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityAddTraits(.isHeader)
                if document == .cancellation || document == .shippingReturns {
                    CancellationReturnsNotice()

                    HStack(spacing: 10) {
                        NavigationLink {
                            ReturnsExchangeView()
                        } label: {
                            actionButton(title: "החזרה והחלפת מידה", icon: "arrow.triangle.2.circlepath", filled: true)
                        }
                        .accessibilityHint("פותח טופס לבקשת החזרה או החלפת מידה")

                        if document == .shippingReturns {
                            NavigationLink {
                                LegalDocumentView(document: .cancellation)
                            } label: {
                                actionButton(title: "ביטול עסקה", icon: "arrow.uturn.backward.circle", filled: false)
                            }
                            .accessibilityHint("פותח את מדיניות ביטול העסקה")
                        }
                    }
                }

                ForEach(Array(document.sections.enumerated()), id: \.offset) { _, section in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(section.0)
                            .zqFont(size: 16, weight: .semibold)
                            .foregroundStyle(EditorialTheme.charcoal)
                            .accessibilityAddTraits(.isHeader)
                        Text(section.1)
                            .zqFont(size: 14)
                            .foregroundStyle(EditorialTheme.charcoal)
                            .lineSpacing(4)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                Text("ZQ — מותג אופנה ישראלי (עוסק פטור)")
                    .zqFont(size: 12)
                    .zqSecondaryText()
                    .padding(.top, 8)
            }
            .padding(16)
        }
        .background(EditorialTheme.alabaster.ignoresSafeArea())
        .navigationTitle(document.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func actionButton(title: String, icon: String, filled: Bool) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .zqFont(size: 13, weight: .semibold)
                .accessibilityHidden(true)
            Text(title)
                .zqFont(size: 13, weight: .semibold)
                .multilineTextAlignment(.center)
        }
        .foregroundStyle(filled ? EditorialTheme.alabaster : EditorialTheme.charcoal)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .padding(.horizontal, 8)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(filled ? EditorialTheme.charcoal : EditorialTheme.alabaster)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(EditorialTheme.charcoal, lineWidth: filled ? 0 : 1.5)
        )
        .contentShape(Rectangle())
    }
}

/// "שירות ומידע" — legal documents and accessibility, shown at the bottom of the home screen
struct InfoLinksSection: View {
    @EnvironmentObject private var store: StoreManager
    @Environment(\.zqHighContrast) private var highContrast

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("שירות ומידע")
                .zqEditorialTitle(20)
                .foregroundStyle(EditorialTheme.charcoal)
                .accessibilityAddTraits(.isHeader)

            VStack(spacing: 0) {
                Button {
                    store.showAccessibilitySheet = true
                } label: {
                    row(title: "הגדרות נגישות", icon: "accessibility")
                }
                .buttonStyle(.plain)
                .accessibilityLabel("הגדרות נגישות")
                .accessibilityHint("פותח את הגדרות הנגישות")

                ForEach(LegalDocument.allCases) { doc in
                    Divider().overlay(EditorialTheme.border(highContrast))
                    NavigationLink {
                        LegalDocumentView(document: doc)
                    } label: {
                        row(title: doc.title, icon: doc.icon)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(doc.title)
                    .accessibilityHint("פותח את \(doc.title)")

                    if doc == .cancellation {
                        Divider().overlay(EditorialTheme.border(highContrast))
                        NavigationLink {
                            ReturnsExchangeView()
                        } label: {
                            row(title: "החזרה והחלפת מידה", icon: "arrow.triangle.2.circlepath")
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("החזרה והחלפת מידה")
                        .accessibilityHint("פותח טופס לבקשת החזרה או החלפת מידה")
                    }
                }
            }
            .editorialCard(cornerRadius: 14)

            Text("ZQ — מותג אופנה ישראלי (עוסק פטור) · שירות לקוחות באינסטגרם @zq.wear.il")
                .zqFont(size: 12)
                .zqSecondaryText()
        }
    }

    private func row(title: String, icon: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .zqFont(size: 15)
                .foregroundStyle(EditorialTheme.charcoal)
                .frame(width: 22)
                .accessibilityHidden(true)
            Text(title)
                .zqFont(size: 15, weight: .medium)
                .foregroundStyle(EditorialTheme.charcoal)
            Spacer()
            Image(systemName: "chevron.left")
                .zqFont(size: 12, weight: .semibold)
                .zqSecondaryText()
                .accessibilityHidden(true)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 13)
        .contentShape(Rectangle())
    }
}
