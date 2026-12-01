import AppIntents
import UIKit

struct TapBeamLiveCardIntent: AppIntent {
    static var title: LocalizedStringResource = "Tap-Beam Business Card"
    static var description = IntentDescription("Opens your live business card directly in Safari so bringing two iPhones together beams our custom web card.")
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        await UIApplication.shared.open(Brand.shared.identity.profileURL)
        return .result()
    }
}

struct OpenBusinessCardIntent: AppIntent {
    static var title: LocalizedStringResource = "Open Business Card"
    static var description = IntentDescription("Opens your digital business card for instant AirDrop tap-to-share or QR scanning.")
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        AppRouter.shared.selectedTab = .card
        AppRouter.shared.showQRSheet = false
        return .result()
    }
}

struct ShowBusinessCardQRIntent: AppIntent {
    static var title: LocalizedStringResource = "Show QR Code"
    static var description = IntentDescription("Opens your business card QR code at full brightness for instant iPhone or Android scanning.")
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        AppRouter.shared.selectedTab = .card
        AppRouter.shared.showQRSheet = true
        return .result()
    }
}

struct WriteBlankNFCIntent: AppIntent {
    static var title: LocalizedStringResource = "Write Blank NFC Tag"
    static var description = IntentDescription("Opens the CoreNFC writer to program a separate blank NTAG213 or NTAG215 business card.")
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        AppRouter.shared.selectedTab = .setup
        AppRouter.shared.triggerNFCWrite = true
        return .result()
    }
}

struct TemplateShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: TapBeamLiveCardIntent(),
            phrases: [
                "Beam my card with \(.applicationName)",
                "Tap beam card with \(.applicationName)",
            ],
            shortTitle: "Tap-Beam Live Card",
            systemImageName: "iphone.radiowaves.left.and.right"
        )
        AppShortcut(
            intent: OpenBusinessCardIntent(),
            phrases: [
                "Open \(.applicationName)",
                "Share my business card with \(.applicationName)",
            ],
            shortTitle: "Open Business Card",
            systemImageName: "person.text.rectangle"
        )
        AppShortcut(
            intent: ShowBusinessCardQRIntent(),
            phrases: [
                "Show QR code in \(.applicationName)",
                "Scan my business card with \(.applicationName)",
            ],
            shortTitle: "Show Scan QR",
            systemImageName: "qrcode"
        )
        AppShortcut(
            intent: WriteBlankNFCIntent(),
            phrases: [
                "Write NFC tag in \(.applicationName)",
            ],
            shortTitle: "Write Blank NFC Tag",
            systemImageName: "wave.3.right"
        )
    }
}
