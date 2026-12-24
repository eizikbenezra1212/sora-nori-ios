import SwiftUI

// MARK: - Cancellation & returns policy summary (checkout, cancellation and returns screens)

/// Clear summary of cancellation and returns terms, shown at checkout and on the cancellation / returns screens.
struct CancellationReturnsNotice: View {
    @Environment(\.zqHighContrast) private var highContrast

    private let items: [(icon: String, title: String, text: String)] = [
        (
            "bolt.circle",
            "ביטול מהיר ללא עלות",
            "ניתן לבטל או לעדכן הזמנה ללא עלות בתוך 24 שעות מרגע ביצועה (לפני תחילת הכנת המשלוח)."
        ),
        (
            "arrow.uturn.backward.circle",
            "החזרה לאחר קבלת המשלוח",
            "לפי חוק הגנת הצרכן, ניתן להחזיר או להחליף פריט חדש שלא נלבש, באריזתו המקורית ועם תווית, בתוך 14 יום מקבלת החבילה. דמי ביטול: עד 5% או ₪100 — הנמוך מביניהם. משלוח ההחזרה לכתובתנו בישראל חל על הלקוח, למעט במקרה של פגם."
        ),
        (
            "checkmark.seal",
            "פגם, נזק או אי־התאמה",
            "במקרה של פגם במוצר, נזק במשלוח או אובדן חבילה — החלפה לפריט חדש או החזר כספי מלא ללא עלות (0 ₪), עד 30 יום מקבלת המשלוח."
        ),
        (
            "mappin.and.ellipse",
            "פרטי משלוח וסירוב קבלה",
            "נא לוודא שכתובת המשלוח ומספר הטלפון תקינים וזמינים לתיאום השליח. משלוח שחוזר עקב כתובת שגויה, אי־איסוף או סירוב קבלה יחויב בעלות משלוח מחדש."
        )
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "info.circle")
                    .zqFont(size: 15, weight: .semibold)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityHidden(true)
                Text("ביטול, החזרות והחלפות — בקצרה")
                    .zqFont(size: 15, weight: .bold)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityAddTraits(.isHeader)
            }

            ForEach(Array(items.enumerated()), id: \.offset) { _, item in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: item.icon)
                        .zqFont(size: 15, weight: .medium)
                        .foregroundStyle(EditorialTheme.sand)
                        .frame(width: 20)
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.title)
                            .zqFont(size: 13, weight: .semibold)
                            .foregroundStyle(EditorialTheme.charcoal)
                        Text(item.text)
                            .zqFont(size: 12.5)
                            .foregroundStyle(EditorialTheme.charcoal)
                            .lineSpacing(3)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .accessibilityElement(children: .combine)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(EditorialTheme.stoneSurface)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(highContrast ? EditorialTheme.charcoal : EditorialTheme.sandSoft, lineWidth: highContrast ? 1.5 : 1)
        )
    }
}

// MARK: - Return / size exchange requests (saved on the device)

enum ReturnRequestKind: String, Codable, CaseIterable, Identifiable {
    case refund
    case exchange

    var id: String { rawValue }

    var title: String {
        switch self {
        case .refund: return "החזרה לקבלת החזר כספי"
        case .exchange: return "החלפת מידה"
        }
    }
}

struct ReturnRequestRecord: Codable, Identifiable, Hashable {
    let id: UUID
    let reference: String
    let createdAt: Date
    let orderNumber: String
    let fullName: String
    let contact: String
    let kind: ReturnRequestKind
    let newSize: String?
    let reason: String
    let note: String
}

/// Stores return / exchange requests on the device.
@MainActor
final class ReturnRequestStore: ObservableObject {
    static let shared = ReturnRequestStore()

    @Published private(set) var requests: [ReturnRequestRecord] = []
    private let key = "zq_return_requests_v1"

    private init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let saved = try? JSONDecoder().decode([ReturnRequestRecord].self, from: data) {
            requests = saved
        }
    }

    func add(_ request: ReturnRequestRecord) {
        requests.insert(request, at: 0)
        if let data = try? JSONEncoder().encode(requests) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    static func makeReference() -> String {
        let alphabet = Array("ABCDEFGHJKLMNPQRSTUVWXYZ23456789")
        let suffix = String((0..<6).map { _ in alphabet.randomElement() ?? "X" })
        return "RET-\(suffix)"
    }
}

// MARK: - Returns & size exchange screen

struct ReturnsExchangeView: View {
    @EnvironmentObject private var store: StoreManager
    @ObservedObject private var requestStore = ReturnRequestStore.shared
    @Environment(\.zqHighContrast) private var highContrast

    /// Optional order number to prefill (e.g. from a recent order card)
    var prefillOrderNumber: String? = nil

    @State private var orderNumber: String = ""
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var phone: String = ""
    @State private var kind: ReturnRequestKind = .refund
    @State private var newSize: String = ""
    @State private var reason: String = ""
    @State private var note: String = ""
    @State private var validationMessage: String? = nil
    @State private var submitted: ReturnRequestRecord? = nil
    @State private var didPrefill = false

    private let sizes = ["XS", "S", "M", "L", "XL", "XXL"]
    private let reasons = [
        "התחרטתי / שינוי דעה",
        "המידה לא מתאימה",
        "הפריט שונה מההזמנה",
        "פגם או נזק בפריט",
        "אחר"
    ]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {
                Text("החזרה והחלפת מידה")
                    .zqEditorialTitle(24)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityAddTraits(.isHeader)

                Text("מלאו את הפרטים ונחזור אליכם עם הנחיות ההמשך. שמרו את מספר האסמכתא שתקבלו.")
                    .zqFont(size: 14)
                    .zqSecondaryText()
                    .fixedSize(horizontal: false, vertical: true)

                CancellationReturnsNotice()

                if let submitted {
                    confirmationCard(submitted)
                } else {
                    formCard
                }

                serviceLinksCard

                if !requestStore.requests.isEmpty {
                    previousRequestsCard
                }
            }
            .padding(16)
            .padding(.bottom, 24)
        }
        .background(EditorialTheme.alabaster.ignoresSafeArea())
        .navigationTitle("החזרה והחלפת מידה")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear(perform: prefillIfNeeded)
    }

    private func prefillIfNeeded() {
        guard !didPrefill else { return }
        didPrefill = true
        if let prefillOrderNumber, !prefillOrderNumber.isEmpty {
            orderNumber = prefillOrderNumber
        } else if orderNumber.isEmpty, let latest = store.orders.first {
            orderNumber = latest.orderNumber
        }
        let address = store.shippingAddress
        if fullName.isEmpty { fullName = address.fullName }
        if email.isEmpty { email = address.email }
        if phone.isEmpty { phone = address.phone }
    }

    // MARK: Form

    private var formCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            fieldLabel("מספר הזמנה")
            formField("לדוגמה ZQ-XXXXXX", text: $orderNumber, autocap: false)
                .textInputAutocapitalization(.characters)
                .environment(\.layoutDirection, .leftToRight)
                .multilineTextAlignment(.trailing)

            fieldLabel("שם מלא")
            formField("שם מלא", text: $fullName)

            fieldLabel("אימייל או טלפון")
            formField("אימייל", text: $email, keyboard: .emailAddress, autocap: false)
                .environment(\.layoutDirection, .leftToRight)
                .multilineTextAlignment(.trailing)
            formField("טלפון", text: $phone, keyboard: .phonePad)
                .environment(\.layoutDirection, .leftToRight)
                .multilineTextAlignment(.trailing)

            fieldLabel("סוג הבקשה")
            VStack(spacing: 8) {
                ForEach(ReturnRequestKind.allCases) { option in
                    Button {
                        kind = option
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: kind == option ? "largecircle.fill.circle" : "circle")
                                .zqFont(size: 17)
                                .foregroundStyle(kind == option ? EditorialTheme.charcoal : EditorialTheme.taupe)
                                .accessibilityHidden(true)
                            Text(option.title)
                                .zqFont(size: 14, weight: kind == option ? .semibold : .regular)
                                .foregroundStyle(EditorialTheme.charcoal)
                            Spacer()
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 11)
                        .background(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(kind == option ? EditorialTheme.stoneSurface : EditorialTheme.alabaster)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .stroke(kind == option ? EditorialTheme.charcoal : EditorialTheme.hairline, lineWidth: kind == option ? 1.5 : 1)
                        )
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(option.title)
                    .accessibilityAddTraits(kind == option ? [.isSelected, .isButton] : .isButton)
                }
            }

            if kind == .exchange {
                fieldLabel("המידה המבוקשת")
                HStack(spacing: 6) {
                    ForEach(sizes, id: \.self) { size in
                        Button {
                            newSize = size
                        } label: {
                            Text(size)
                                .zqFont(size: 13, weight: newSize == size ? .bold : .medium)
                                .foregroundStyle(newSize == size ? EditorialTheme.alabaster : EditorialTheme.charcoal)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 10)
                                .background(
                                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                                        .fill(newSize == size ? EditorialTheme.charcoal : EditorialTheme.alabaster)
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                                        .stroke(newSize == size ? EditorialTheme.charcoal : EditorialTheme.hairline, lineWidth: 1)
                                )
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("מידה \(size)")
                        .accessibilityAddTraits(newSize == size ? [.isSelected, .isButton] : .isButton)
                    }
                }
                .environment(\.layoutDirection, .leftToRight)
            }

            fieldLabel("סיבת הבקשה")
            Menu {
                ForEach(reasons, id: \.self) { option in
                    Button(option) { reason = option }
                }
            } label: {
                HStack {
                    Text(reason.isEmpty ? "בחרו סיבה" : reason)
                        .zqFont(size: 14)
                        .foregroundStyle(reason.isEmpty ? EditorialTheme.taupe : EditorialTheme.charcoal)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .zqFont(size: 12, weight: .semibold)
                        .zqSecondaryText()
                        .accessibilityHidden(true)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 11)
                .background(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(EditorialTheme.alabaster)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .stroke(EditorialTheme.hairline, lineWidth: 1)
                )
                .contentShape(Rectangle())
            }
            .accessibilityLabel("סיבת הבקשה")
            .accessibilityValue(reason.isEmpty ? "לא נבחרה" : reason)

            fieldLabel("הערה (אופציונלי)")
            TextField("פרטים נוספים שיעזרו לנו לטפל בבקשה", text: $note, axis: .vertical)
                .lineLimit(3...6)
                .accessibilityLabel("הערה, אופציונלי")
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

            if let validationMessage {
                Text(validationMessage)
                    .zqFont(size: 13, weight: .semibold)
                    .foregroundStyle(EditorialTheme.amber)
                    .fixedSize(horizontal: false, vertical: true)
                    .accessibilityLabel("שגיאה: \(validationMessage)")
            }

            Button(action: submit) {
                Text("שליחת הבקשה")
                    .zqFont(size: 15, weight: .semibold)
                    .foregroundStyle(EditorialTheme.alabaster)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(EditorialTheme.charcoal)
                    )
            }
            .accessibilityHint("שולח את בקשת ההחזרה או החלפת המידה")
        }
        .padding(14)
        .editorialCard(cornerRadius: 14)
    }

    private func fieldLabel(_ text: String) -> some View {
        Text(text)
            .zqFont(size: 13, weight: .semibold)
            .foregroundStyle(EditorialTheme.charcoal)
    }

    private func formField(
        _ placeholder: String,
        text: Binding<String>,
        keyboard: UIKeyboardType = .default,
        autocap: Bool = true
    ) -> some View {
        TextField(placeholder, text: text)
            .keyboardType(keyboard)
            .textInputAutocapitalization(autocap ? .words : .never)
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

    private func submit() {
        var order = orderNumber.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        order = order.replacingOccurrences(of: " ", with: "")
        if !order.isEmpty && !order.hasPrefix("ZQ-") {
            order = order.hasPrefix("ZQ") ? "ZQ-" + order.dropFirst(2) : "ZQ-" + order
        }
        let name = fullName.trimmingCharacters(in: .whitespacesAndNewlines)
        let mail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let tel = phone.trimmingCharacters(in: .whitespacesAndNewlines)

        let suffix = order.hasPrefix("ZQ-") ? String(order.dropFirst(3)) : ""
        let suffixOK = suffix.count >= 4 && suffix.allSatisfy { $0.isLetter || $0.isNumber }
        if !suffixOK {
            validationMessage = "נא להזין מספר הזמנה תקין, למשל ZQ-XXXXXX."
            return
        }
        if name.count < 2 {
            validationMessage = "נא להזין שם מלא."
            return
        }
        let mailOK = mail.contains("@") && mail.contains(".")
        let digits = tel.filter { $0.isNumber }
        if !mailOK && digits.count < 9 {
            validationMessage = "נא להזין אימייל תקין או מספר טלפון."
            return
        }
        if kind == .exchange && newSize.isEmpty {
            validationMessage = "נא לבחור את המידה המבוקשת."
            return
        }
        if reason.isEmpty {
            validationMessage = "נא לבחור את סיבת הבקשה."
            return
        }

        var contactParts: [String] = []
        if mailOK { contactParts.append(mail) }
        if digits.count >= 9 { contactParts.append(tel) }

        let record = ReturnRequestRecord(
            id: UUID(),
            reference: ReturnRequestStore.makeReference(),
            createdAt: Date(),
            orderNumber: order,
            fullName: name,
            contact: contactParts.joined(separator: " · "),
            kind: kind,
            newSize: kind == .exchange ? newSize : nil,
            reason: reason,
            note: note.trimmingCharacters(in: .whitespacesAndNewlines)
        )
        requestStore.add(record)
        orderNumber = order
        validationMessage = nil
        submitted = record
    }

    // MARK: Confirmation

    private func shareText(_ r: ReturnRequestRecord) -> String {
        var lines = [
            "ZQ — בקשת \(r.kind.title)",
            "מספר אסמכתא: \(r.reference)",
            "מספר הזמנה: \(r.orderNumber)",
            "שם: \(r.fullName)",
            "פרטי קשר: \(r.contact)"
        ]
        if let size = r.newSize { lines.append("מידה מבוקשת: \(size)") }
        lines.append("סיבה: \(r.reason)")
        if !r.note.isEmpty { lines.append("הערה: \(r.note)") }
        return lines.joined(separator: "\n")
    }

    private func confirmationCard(_ r: ReturnRequestRecord) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "checkmark.circle.fill")
                    .zqFont(size: 22)
                    .foregroundStyle(EditorialTheme.sage)
                    .accessibilityHidden(true)
                Text("הבקשה נקלטה בהצלחה")
                    .zqEditorialTitle(20)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .accessibilityAddTraits(.isHeader)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("מספר אסמכתא")
                    .zqFont(size: 12)
                    .zqSecondaryText()
                Text(r.reference)
                    .zqFont(size: 22, weight: .bold, design: .monospaced)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .textSelection(.enabled)
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(EditorialTheme.sageSoft)
            )
            .accessibilityElement(children: .combine)

            VStack(alignment: .leading, spacing: 4) {
                Text("הזמנה \(r.orderNumber) · \(r.kind.title)")
                if let size = r.newSize { Text("מידה מבוקשת: \(size)") }
                Text("סיבה: \(r.reason)")
            }
            .zqFont(size: 13)
            .foregroundStyle(EditorialTheme.charcoal)

            Text("כדי שהבקשה תטופל, שלחו את פרטי הבקשה לשירות הלקוחות של ZQ באינסטגרם @zq.wear.il וציינו את מספר האסמכתא. נחזור אליכם עם הנחיות ההמשך.")
                .zqFont(size: 13)
                .zqSecondaryText()
                .fixedSize(horizontal: false, vertical: true)

            ShareLink(item: shareText(r)) {
                HStack(spacing: 6) {
                    Image(systemName: "square.and.arrow.up")
                        .zqFont(size: 13, weight: .semibold)
                    Text("שיתוף פרטי הבקשה")
                        .zqFont(size: 14, weight: .semibold)
                }
                .foregroundStyle(EditorialTheme.alabaster)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(EditorialTheme.charcoal)
                )
            }
            .accessibilityHint("פותח אפשרויות לשליחת פרטי הבקשה לשירות הלקוחות")

            Button {
                submitted = nil
                reason = ""
                newSize = ""
                note = ""
            } label: {
                Text("הגשת בקשה נוספת")
                    .zqFont(size: 14, weight: .semibold)
                    .foregroundStyle(EditorialTheme.charcoal)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(highContrast ? EditorialTheme.charcoal : EditorialTheme.sand, lineWidth: 1.5)
                    )
            }
            .buttonStyle(.plain)
        }
        .padding(14)
        .editorialCard(cornerRadius: 14)
    }

    // MARK: Service links

    private var serviceLinksCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("ביטול עסקה ומדיניות")
                .zqFont(size: 15, weight: .semibold)
                .foregroundStyle(EditorialTheme.charcoal)
                .accessibilityAddTraits(.isHeader)
            HStack(spacing: 14) {
                NavigationLink {
                    LegalDocumentView(document: .cancellation)
                } label: {
                    Text("ביטול עסקה")
                        .zqFont(size: 13, weight: .semibold)
                        .underline()
                        .foregroundStyle(EditorialTheme.charcoal)
                }
                .accessibilityHint("פותח את מדיניות ביטול העסקה")
                NavigationLink {
                    LegalDocumentView(document: .shippingReturns)
                } label: {
                    Text("משלוחים והחזרות")
                        .zqFont(size: 13, weight: .semibold)
                        .underline()
                        .foregroundStyle(EditorialTheme.charcoal)
                }
                .accessibilityHint("פותח את מדיניות המשלוחים וההחזרות")
                Spacer()
            }
            Text("לביטול הזמנה בתוך 24 שעות מרגע ביצועה, פנו לשירות הלקוחות באינסטגרם @zq.wear.il עם מספר ההזמנה.")
                .zqFont(size: 12)
                .zqSecondaryText()
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .editorialCard(cornerRadius: 14)
    }

    private var previousRequestsCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("הבקשות שלי")
                .zqFont(size: 15, weight: .semibold)
                .foregroundStyle(EditorialTheme.charcoal)
                .accessibilityAddTraits(.isHeader)
            ForEach(requestStore.requests) { r in
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(r.reference) · \(r.kind.title)")
                        .zqFont(size: 13, weight: .semibold)
                        .foregroundStyle(EditorialTheme.charcoal)
                    Text("הזמנה \(r.orderNumber) · \(r.createdAt.formatted(date: .abbreviated, time: .omitted))")
                        .zqFont(size: 12)
                        .zqSecondaryText()
                }
                .accessibilityElement(children: .combine)
                if r.id != requestStore.requests.last?.id {
                    Divider()
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .editorialCard(cornerRadius: 14)
    }
}
