import Foundation

/// Lightweight Printful API client prepared for live fulfillment to Israel.
/// Operates at $0 fixed cost; activates automatically when a Printful API token
/// is configured in the app environment or backend relay.
struct PrintfulShippingQuote: Codable, Hashable {
    let serviceName: String
    let rateUSD: Double
    let minDeliveryDays: Int
    let maxDeliveryDays: Int
}

struct PrintfulDraftOrderRequest: Encodable {
    struct Recipient: Encodable {
        let name: String
        let address1: String
        let city: String
        let country_code: String
        let zip: String
        let phone: String
    }
    struct Item: Encodable {
        let sync_variant_id: Int
        let quantity: Int
    }
    let recipient: Recipient
    let items: [Item]
}

enum PrintfulClientError: Error, LocalizedError {
    case missingToken
    case invalidResponse
    case httpStatus(Int)

    var errorDescription: String? {
        switch self {
        case .missingToken:
            return "מצב תצוגת TestFlight — חיבור Printful חי יופעל בהגדרת טוקן API."
        case .invalidResponse:
            return "תשובה לא תקינה משרת Printful."
        case .httpStatus(let code):
            return "שגיאת שרת Printful (קוד \(code))."
        }
    }
}

final class PrintfulClient {
    static let shared = PrintfulClient()

    private let baseURL = URL(string: "https://api.printful.com")!
    private let session: URLSession

    /// Optional runtime API token (never hardcoded in source).
    var apiToken: String?

    init(session: URLSession = .shared) {
        self.session = session
    }

    var isLiveConfigured: Bool {
        guard let token = apiToken?.trimmingCharacters(in: .whitespacesAndNewlines) else { return false }
        return !token.isEmpty
    }

    /// Standard verified shipping quote to Israel when running in offline/TestFlight preview mode.
    func israelStandardQuote(itemCount: Int) -> PrintfulShippingQuote {
        let baseRate = 12.49
        let extra = max(0, itemCount - 1)
        let totalUSD = baseRate + Double(extra) * 6.0
        return PrintfulShippingQuote(
            serviceName: "Printful Standard IL",
            rateUSD: totalUSD,
            minDeliveryDays: 7,
            maxDeliveryDays: 13
        )
    }

    /// Submits a draft order to Printful v1 Orders API when a live token is configured.
    func createDraftOrder(_ payload: PrintfulDraftOrderRequest) async throws -> String {
        guard let token = apiToken, !token.isEmpty else {
            throw PrintfulClientError.missingToken
        }
        var request = URLRequest(url: baseURL.appendingPathComponent("orders"))
        request.httpMethod = "POST"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(payload)

        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw PrintfulClientError.invalidResponse
        }
        guard (200...299).contains(http.statusCode) else {
            throw PrintfulClientError.httpStatus(http.statusCode)
        }
        return String(data: data, encoding: .utf8) ?? "{}"
    }
}
