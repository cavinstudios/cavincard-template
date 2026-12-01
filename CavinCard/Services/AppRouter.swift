import SwiftUI

@MainActor
final class AppRouter: ObservableObject {
    static let shared = AppRouter()

    enum Tab: Hashable {
        case card
        case setup
    }

    @Published var selectedTab: Tab = .card
    @Published var showQRSheet = false
    @Published var showSafariPreview = false
    @Published var showContactSheet = false
    @Published var triggerNFCWrite = false

    /// Derives the app's custom URL scheme from the active client's profile URL,
    /// so each white-label client responds to its own scheme (e.g. `texasjdcdivingcard`).
    var urlScheme: String {
        Brand.shared.identity.profileURL.scheme?.lowercased() ?? "digitalcard"
    }

    func handleIncomingURL(_ url: URL) {
        guard url.scheme?.lowercased() == urlScheme else { return }
        switch url.host?.lowercased() {
        case "qr":
            selectedTab = .card
            showQRSheet = true
        case "nfc":
            selectedTab = .setup
            triggerNFCWrite = true
        case "preview", "web":
            selectedTab = .card
            showSafariPreview = true
        default:
            selectedTab = .card
            showQRSheet = false
        }
    }
}
