import AuthenticationServices
import Foundation
import UIKit

struct ZQCreateOrderResponse: Decodable {
    let orderId: String
    let paypalOrderId: String
    let approveUrl: String
    let subtotalIls: Int
    let shippingIls: Int
    let totalIls: Int
}

struct ZQCapturedOrderPayload: Decodable {
    let orderId: String
    let paypalOrderId: String
    let paypalCaptureId: String?
    let paymentStatus: String
    let fulfillmentStatus: String
    let totalIls: Int
    let subtotalIls: Int?
    let shippingIls: Int?
    let trackingNumber: String?
    let trackingUrl: String?
    let createdAt: String?
    let paidAt: String?
}

struct ZQCaptureOrderResponse: Decodable {
    let ok: Bool
    let order: ZQCapturedOrderPayload
}

struct ZQOrderStatusResponse: Decodable {
    let orderId: String
    let paymentStatus: String
    let fulfillmentStatus: String
    let trackingNumber: String?
    let trackingUrl: String?
    let totalIls: Int
    let createdAt: String?
    let paidAt: String?
}

enum ZQPayPalAuthResult {
    case approved(token: String)
    case cancelled
}

enum ZQCheckoutError: LocalizedError {
    case invalidResponse
    case serverError(String)
    case invalidApproveURL
    case paymentNotCompleted

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "אירעה שגיאת תקשורת מול שרת התשלומים. נסו שוב בעוד רגע."
        case .serverError(let message):
            return message
        case .invalidApproveURL:
            return "לא ניתן לפתוח את עמוד התשלום של PayPal כרגע."
        case .paymentNotCompleted:
            return "התשלום לא הושלם. לא בוצע חיוב."
        }
    }
}

private struct ZQErrorResponse: Decodable {
    let error: String?
}

final class ZQCheckoutClient {
    static let shared = ZQCheckoutClient()

    private let baseURL = URL(string: "https://zq-checkout.eizikbenezra9191.workers.dev")!
    private let callbackScheme = "zqfashion"
    private let session: URLSession

    private init() {
        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 30
        config.timeoutIntervalForResource = 45
        self.session = URLSession(configuration: config)
    }

    func createOrder(items: [CartItem], shipping: ShippingAddress) async throws -> ZQCreateOrderResponse {
        struct ItemBody: Encodable {
            let productId: String
            let color: String
            let size: String
            let quantity: Int
        }
        struct ShippingBody: Encodable {
            let fullName: String
            let email: String
            let phone: String
            let street: String
            let city: String
            let postalCode: String
            let country: String
            let notes: String
        }
        struct CreateBody: Encodable {
            let items: [ItemBody]
            let shipping: ShippingBody
        }

        let payload = CreateBody(
            items: items.map {
                ItemBody(
                    productId: $0.productId,
                    color: $0.color.hebrewName,
                    size: $0.size.rawValue,
                    quantity: $0.quantity
                )
            },
            shipping: ShippingBody(
                fullName: shipping.fullName.trimmingCharacters(in: .whitespacesAndNewlines),
                email: shipping.email.trimmingCharacters(in: .whitespacesAndNewlines),
                phone: shipping.phone.trimmingCharacters(in: .whitespacesAndNewlines),
                street: shipping.street.trimmingCharacters(in: .whitespacesAndNewlines),
                city: shipping.city.trimmingCharacters(in: .whitespacesAndNewlines),
                postalCode: shipping.postalCode.trimmingCharacters(in: .whitespacesAndNewlines),
                country: "IL",
                notes: shipping.notes.trimmingCharacters(in: .whitespacesAndNewlines)
            )
        )

        var request = URLRequest(url: baseURL.appendingPathComponent("api/orders/create"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("ZQ-iOS/1.0", forHTTPHeaderField: "User-Agent")
        request.httpBody = try JSONEncoder().encode(payload)

        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw ZQCheckoutError.invalidResponse
        }
        guard (200...299).contains(http.statusCode) else {
            let message = (try? JSONDecoder().decode(ZQErrorResponse.self, from: data))?.error
                ?? "שגיאה ביצירת ההזמנה ((http.statusCode))"
            throw ZQCheckoutError.serverError(message)
        }
        return try JSONDecoder().decode(ZQCreateOrderResponse.self, from: data)
    }

    func captureOrder(paypalOrderId: String) async throws -> ZQCaptureOrderResponse {
        struct CaptureBody: Encodable {
            let paypalOrderId: String
        }

        var request = URLRequest(url: baseURL.appendingPathComponent("api/orders/capture"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("ZQ-iOS/1.0", forHTTPHeaderField: "User-Agent")
        request.httpBody = try JSONEncoder().encode(CaptureBody(paypalOrderId: paypalOrderId))

        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else {
            throw ZQCheckoutError.invalidResponse
        }
        guard (200...299).contains(http.statusCode) else {
            let message = (try? JSONDecoder().decode(ZQErrorResponse.self, from: data))?.error
                ?? "אישור התשלום נכשל ((http.statusCode))"
            throw ZQCheckoutError.serverError(message)
        }
        let decoded = try JSONDecoder().decode(ZQCaptureOrderResponse.self, from: data)
        guard decoded.ok, decoded.order.paymentStatus == "PAID" else {
            throw ZQCheckoutError.paymentNotCompleted
        }
        return decoded
    }

    func fetchOrderStatus(orderId: String) async throws -> ZQOrderStatusResponse {
        let encodedId = orderId.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? orderId
        var request = URLRequest(url: baseURL.appendingPathComponent("api/orders/(encodedId)"))
        request.httpMethod = "GET"
        request.setValue("ZQ-iOS/1.0", forHTTPHeaderField: "User-Agent")

        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
            throw ZQCheckoutError.invalidResponse
        }
        return try JSONDecoder().decode(ZQOrderStatusResponse.self, from: data)
    }

    @MainActor
    func authenticatePayPal(approveURL: URL) async throws -> ZQPayPalAuthResult {
        try await withCheckedThrowingContinuation { continuation in
            let presenter = WebAuthPresentationProvider()
            let authSession = ASWebAuthenticationSession(
                url: approveURL,
                callbackURLScheme: callbackScheme
            ) { callbackURL, error in
                // Retain presenter until completion callback fires
                _ = presenter

                if let authError = error as? ASWebAuthenticationSessionError,
                   authError.code == .canceledLogin {
                    continuation.resume(returning: .cancelled)
                    return
                }
                if let error {
                    continuation.resume(throwing: error)
                    return
                }
                guard let callbackURL,
                      let components = URLComponents(url: callbackURL, resolvingAgainstBaseURL: false) else {
                    continuation.resume(returning: .cancelled)
                    return
                }

                if components.host == "paypal-return" {
                    let token = components.queryItems?.first(where: { $0.name == "token" })?.value ?? ""
                    if !token.isEmpty {
                        continuation.resume(returning: .approved(token: token))
                    } else {
                        continuation.resume(returning: .cancelled)
                    }
                } else {
                    continuation.resume(returning: .cancelled)
                }
            }
            authSession.presentationContextProvider = presenter
            authSession.prefersEphemeralWebBrowserSession = false
            if !authSession.start() {
                continuation.resume(throwing: ZQCheckoutError.invalidApproveURL)
            }
        }
    }
}

@MainActor
private final class WebAuthPresentationProvider: NSObject, ASWebAuthenticationPresentationContextProviding {
    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
        let activeScene = scenes.first(where: { $0.activationState == .foregroundActive }) ?? scenes.first
        if let keyWindow = activeScene?.windows.first(where: { $0.isKeyWindow }) {
            return keyWindow
        }
        if let firstWindow = activeScene?.windows.first {
            return firstWindow
        }
        return ASPresentationAnchor()
    }
}
