import AppIntents
import UIKit

struct TapBeamLiveCardIntent: AppIntent {
    static var title: LocalizedStringResource = "Tap-Beam Executive Card"
    static var description = IntentDescription("Opens Chris Cavin's live obsidian-and-gold card directly in Safari so bringing two iPhones together beams our custom web card.")
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        await UIApplication.shared.open(ExecutiveIdentity.profileURL)
        return .result()
    }
}

struct OpenExecutiveCardIntent: AppIntent {
    static var title: LocalizedStringResource = "Open Chris Cavin Card"
    static var description = IntentDescription("Opens Chris Cavin's executive digital business card for instant AirDrop tap-to-share or QR scanning.")
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        AppRouter.shared.selectedTab = .card
        AppRouter.shared.showQRSheet = false
        return .result()
    }
}

struct ShowExecutiveQRIntent: AppIntent {
    static var title: LocalizedStringResource = "Show Chris Cavin QR Code"
    static var description = IntentDescription("Opens Chris Cavin's executive QR code at full brightness for instant iPhone or Android scanning.")
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        AppRouter.shared.selectedTab = .card
        AppRouter.shared.showQRSheet = true
        return .result()
    }
}

struct WriteExecutiveNFCIntent: AppIntent {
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

struct CavinCardShortcuts: AppShortcutsProvider {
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
            intent: OpenExecutiveCardIntent(),
            phrases: [
                "Open \(.applicationName)",
                "Share Chris Cavin card with \(.applicationName)",
            ],
            shortTitle: "Open Executive Card",
            systemImageName: "person.text.rectangle"
        )
        AppShortcut(
            intent: ShowExecutiveQRIntent(),
            phrases: [
                "Show QR code in \(.applicationName)",
                "Scan Chris Cavin with \(.applicationName)",
            ],
            shortTitle: "Show Scan QR",
            systemImageName: "qrcode"
        )
        AppShortcut(
            intent: WriteExecutiveNFCIntent(),
            phrases: [
                "Write NFC tag in \(.applicationName)",
            ],
            shortTitle: "Write Blank NFC Tag",
            systemImageName: "wave.3.right"
        )
    }
}
